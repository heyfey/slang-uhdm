import os,sys
sys.argv=[sys.argv[0]]
exec(open(os.environ['V']+'/mkcases.py').read().split('# A: unpacked')[0].replace("R=sys.argv[1]","R=os.environ['V']+'/atk2'"))
def mm(name, body, pk=True): C[name]=(PK if pk else '')+body
for kw in ('tri','wand','wor','uwire','tri0','tri1','triand','trior'):
    mm(f'K/k_{kw}_nodim', f'''module dut(input logic [4:0] x, output logic [4:0] y);
  {kw} p::t m;
  assign m = x;
  assign y = m;
endmodule
''')
for kw in ('wor','tri0','tri1','triand','trior'):
    mm(f'K/k_{kw}_unp', f'''module dut(input logic [4:0] x, output logic [4:0] y);
  {kw} p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
mm('K/k_tri_2d', '''module dut(input logic [4:0] x, output logic [4:0] y);
  tri p::t m [2][2];
  assign m[0][0] = x; assign m[1][1] = ~x; assign m[0][1] = x; assign m[1][0] = x;
  assign y = m[0][0] ^ m[1][1];
endmodule
''')
mm('K/k_tri_local', '''module dut(input logic [4:0] x, output logic [4:0] y);
  typedef struct packed { logic [3:0] a; logic b; } lt;
  tri lt m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
mm('K/k_tri_iface', '''interface ifc;
  tri p::t m [2];
endinterface
module dut(input logic [4:0] x, output logic [4:0] y);
  ifc i();
  assign i.m[0] = x; assign i.m[1] = ~x;
  assign y = i.m[0] & i.m[1];
endmodule
''')
mm('K/k_tri_inport', '''module dut(input tri p::t a [2], output logic [4:0] y);
  assign y = a[0] | a[1];
endmodule
''')
mm('K/k_tri_multi', '''module dut(input logic [4:0] x, output logic [4:0] y);
  tri p::t m [2], n [2];
  assign m[0] = x; assign m[1] = ~x; assign n[0] = x; assign n[1] = x;
  assign y = m[0] ^ m[1] ^ n[0];
endmodule
''')
mm('K/k_wire_multi', '''module dut(input logic [4:0] x, output logic [4:0] y);
  wire p::t m [2], n [2];
  assign m[0] = x; assign m[1] = ~x; assign n[0] = x; assign n[1] = x;
  assign y = m[0] ^ m[1] ^ n[0];
endmodule
''')
mm('K/k_var_gen', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    var p::t r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
mm('K/k_var_unp2', '''module dut(input logic [4:0] x, output logic [4:0] y);
  var p::t m [2][2];
  assign m[0][0] = x; assign m[1][1] = ~x; assign m[0][1] = x; assign m[1][0] = x;
  assign y = m[0][0] ^ m[1][1];
endmodule
''')
mm('K/k_var_unp_comb', '''module dut(input logic [4:0] x, output logic [4:0] y);
  var p::t m [2];
  always_comb begin m[0] = x; m[1] = ~x; end
  assign y = m[0] ^ m[1];
endmodule
''')
mm('K/k_tri_gen', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    tri p::t r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
mm('K/k_gen_unp_case', '''module dut #(parameter int K = 1) (input logic [4:0] x, output logic [4:0] y);
  case (K)
    1: begin : c1
      p::t r [2];
      assign r[0] = x; assign r[1] = ~x;
      assign y = r[0] ^ r[1];
    end
    default: begin : cd
      assign y = '0;
    end
  endcase
endmodule
''')
for k,v in C.items():
    d=os.path.join(R,k); os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(v)
print(len(C))
