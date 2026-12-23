import os,sys
R=sys.argv[1]
PK='''package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef t ta;
  typedef ta taa;
  typedef logic [3:0] w_t;
  typedef struct packed { w_t a; reg b; } tw;
  typedef struct packed { logic [1:0][1:0] a; logic b; } tpd;
  typedef struct packed signed { logic [3:0] a; logic b; } tsg;
  typedef struct packed { logic [3:0] a; logic [1:0] e; } tenumless;
  typedef struct { logic [3:0] a; logic b; } tu;
endpackage
'''
C={}
def m(name, body, pk=True): C[name]=(PK if pk else '')+body
# A: unpacked arrays of package structs
m('A/a01_tri', '''module dut(input logic [4:0] x, output logic [4:0] y);
  tri p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a02_wand', '''module dut(input logic [4:0] x, output logic [4:0] y);
  wand p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a03_wire', '''module dut(input logic [4:0] x, output logic [4:0] y);
  wire p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a04_var', '''module dut(input logic [4:0] x, output logic [4:0] y);
  var p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a05_outport', '''module dut(input logic [4:0] x, output p::t o [2]);
  assign o[0] = x; assign o[1] = ~x;
endmodule
''')
m('A/a06_inwire', '''module dut(input wire p::t a [2], output logic [4:0] y);
  assign y = a[0] | a[1];
endmodule
''')
m('A/a07_iface', '''interface ifc;
  p::t m [2];
endinterface
module dut(input logic [4:0] x, output logic [4:0] y);
  ifc i();
  assign i.m[0] = x; assign i.m[1] = ~x;
  assign y = i.m[0] & i.m[1];
endmodule
''')
m('A/a08_genfor', '''module dut(input logic [4:0] x, output logic [9:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    p::t m [2];
    assign m[0] = x ^ g; assign m[1] = ~x;
    assign y[g*5 +: 5] = m[0] ^ m[1];
  end
endmodule
''')
m('A/a09_alias2', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::taa m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a10_pdmember', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::tpd m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a11_packunp', '''module dut(input logic [9:0] x, output logic [9:0] y);
  p::t [1:0] m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a12_range', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::t m [0:2];
  assign m[0] = x; assign m[1] = ~x; assign m[2] = x;
  assign y = m[0] ^ m[1] ^ m[2];
endmodule
''')
m('A/a13_tdmember', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::tw m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a14_signed', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::tsg m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a15_unpstruct', '''module dut(input logic [3:0] x, output logic [3:0] y);
  p::tu m [2];
  assign m[0].a = x; assign m[1].a = ~x;
  assign m[0].b = 1'b0; assign m[1].b = 1'b1;
  assign y = m[0].a ^ m[1].a;
endmodule
''')
m('A/a16_param_child', '''module child #(parameter int N = 2) (input logic [4:0] x, output logic [4:0] y);
  p::t m [N];
  for (genvar g = 0; g < N; g++) begin : f
    assign m[g] = x ^ g;
  end
  assign y = m[0] ^ m[N-1];
endmodule
module dut(input logic [4:0] x, output logic [4:0] y0, y1);
  child #(2) c0(.x(x), .y(y0));
  child #(3) c1(.x(x), .y(y1));
endmodule
''')
m('A/a17_2d_alias', '''module dut(input logic [4:0] x, output logic [4:0] y);
  p::ta m [2][2];
  assign m[0][0] = x; assign m[1][1] = ~x; assign m[0][1] = x; assign m[1][0] = x;
  assign y = m[0][0] ^ m[1][1];
endmodule
''')
m('A/a18_member_write', '''module dut(input logic [3:0] x, output logic [3:0] y, output logic z);
  p::t m [2];
  always_comb begin
    m[0].a = x; m[0].b = 1'b0;
    m[1] = '0;
  end
  assign y = m[0].a | m[1].a;
  assign z = m[1].b;
endmodule
''')
m('A/a19_uwire', '''module dut(input logic [4:0] x, output logic [4:0] y);
  uwire p::t m [2];
  assign m[0] = x; assign m[1] = ~x;
  assign y = m[0] ^ m[1];
endmodule
''')
m('A/a20_ifport', '''interface ifc;
  p::t m [2];
  modport mp(input m);
endinterface
module sub(ifc.mp i, output logic [4:0] y);
  assign y = i.m[0] ^ i.m[1];
endmodule
module dut(input logic [4:0] x, output logic [4:0] y);
  ifc i();
  assign i.m[0] = x; assign i.m[1] = ~x;
  sub s(.i(i), .y(y));
endmodule
''')
# B: generate-block package structs
m('B/b01_gencase', '''module dut #(parameter int K = 1) (input logic [4:0] x, output logic [4:0] y);
  case (K)
    1: begin : c1
      p::t r;
      assign r = x;
      assign y = r;
    end
    default: begin : cd
      assign y = '0;
    end
  endcase
endmodule
''')
m('B/b02_genfor_wire', '''module dut(input logic [4:0] x, output logic [9:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    wire p::t r;
    assign r = x ^ g;
    assign y[g*5 +: 5] = r;
  end
endmodule
''')
m('B/b04_nested', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [9:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    if (E) begin : gi
      p::t r;
      assign r = x;
      assign y[g*5 +: 5] = r;
    end
  end
endmodule
''')
m('B/b05_namesake', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y, output logic [4:0] z);
  p::t r;
  assign r = ~x;
  assign z = r;
  if (E) begin : gb
    p::t r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b06_hier', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::t r;
    assign r = x;
  end
  assign y = gb.r;
endmodule
''')
m('B/b07_localstruct', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  typedef struct packed { logic [3:0] a; logic b; } lt;
  if (E) begin : gb
    lt r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b07b_localstruct_comb', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  typedef struct packed { logic [3:0] a; logic b; } lt;
  if (E) begin : gb
    lt r;
    always_comb begin
      r = x;
      r.b = 1'b0;
    end
    assign y = r;
  end
endmodule
''')
m('B/b07c_gen_struct_inline', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    struct packed { logic [3:0] a; logic b; } r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b09_memberlhs', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::t r;
    assign r.a = x[3:0];
    assign r.b = x[4];
    assign y = r;
  end
endmodule
''')
m('B/b10_genfor_loopvar', '''module dut(input logic [4:0] x, output logic [9:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    p::t r;
    always_comb begin
      r = x;
      r.a[g] = 1'b1;
    end
    assign y[g*5 +: 5] = r;
  end
endmodule
''')
m('B/b11_imported_local', '''import p::*;
module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    t r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b12_gen_tw', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::tw r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b13_gen_pd', '''module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::tpd r;
    assign r = x;
    assign y = r;
  end
endmodule
''')
m('B/b14_gen_sub', '''module child(input logic [4:0] x, output logic [4:0] y);
  if (1) begin : gb
    p::t r;
    assign r = x;
    assign y = r;
  end
endmodule
module dut(input logic [4:0] x, output logic [4:0] y0, y1);
  child c0(.x(x), .y(y0));
  child c1(.x(~x), .y(y1));
endmodule
''')
# C: var keyword
m('C/c01_invar', '''module dut(input var logic [3:0] a, output logic [3:0] y);
  assign y = a;
endmodule
''', False)
m('C/c02_varbit', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var bit [3:0] v;
  always_comb v = a;
  assign y = v;
endmodule
''', False)
m('C/c03_varint', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var int v;
  always_comb v = a;
  assign y = v[3:0];
endmodule
''', False)
m('C/c04_varimplicit', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var [3:0] v;
  always_comb v = a;
  assign y = v;
endmodule
''', False)
m('C/c05_varpkg', '''module dut(input logic [4:0] x, output logic [4:0] y);
  var p::t v;
  always_comb v = x;
  assign y = v;
endmodule
''')
m('C/c07_varunp', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v [2];
  always_comb begin v[0] = a; v[1] = ~a; end
  assign y = v[0] ^ v[1];
endmodule
''', False)
m('C/c08_outvar', '''module dut(input logic [3:0] a, output var logic [3:0] y);
  always_comb y = a;
endmodule
''', False)
m('C/c10_varenum', '''module dut(input logic a, output logic [1:0] y);
  var enum logic [1:0] {A, B} e;
  always_comb e = a ? B : A;
  assign y = e;
endmodule
''', False)
m('C/c11_varlocalstruct', '''module dut(input logic [4:0] a, output logic [4:0] y);
  typedef struct packed { logic [3:0] a; logic b; } lt;
  var lt v;
  always_comb v = a;
  assign y = v;
endmodule
''', False)
m('C/c12_vartd', '''module dut(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] w_t;
  var w_t v;
  always_comb v = a;
  assign y = v;
endmodule
''', False)
m('C/c13_varmulti', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v, w;
  always_comb begin v = a; w = ~a; end
  assign y = v ^ w;
endmodule
''', False)
m('C/c14_varparamchild', '''module child #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] y);
  var logic [W-1:0] v;
  always_comb v = a;
  assign y = v;
endmodule
module dut(input logic [3:0] a, output logic [3:0] y, output logic [1:0] z);
  child #(4) c0(.a(a), .y(y));
  child #(2) c1(.a(a[1:0]), .y(z));
endmodule
''', False)
m('C/c15_varsigned', '''module dut(input logic [3:0] a, output logic [3:0] y);
  var logic signed [3:0] v;
  always_comb v = a;
  assign y = v;
endmodule
''', False)
m('C/c16_inoutvarless', '''module dut(input logic [3:0] a, output logic [3:0] y);
  logic [3:0] v;
  var logic u;
  always_comb begin v = a; u = a[0]; end
  assign y = v ^ {4{u}};
endmodule
''', False)
# D: wire T [d] x over packed structs
m('D/d01_2packed', '''module dut(input logic [19:0] x, output logic [19:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [1:0][1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d02_tri', '''module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  tri t [2:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d03_unpdim', '''module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [2:0] w [2];
  assign w[0] = x; assign w[1] = ~x;
  assign y = w[0] ^ w[1];
endmodule
''', False)
m('D/d04_init', '''module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [2:0] w = x;
  assign y = w;
endmodule
''', False)
m('D/d06_multi', '''module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [2:0] w1, w2;
  assign w1 = x; assign w2 = ~x;
  assign y = w1 ^ w2;
endmodule
''', False)
m('D/d07_gen', '''module dut #(parameter bit E = 1) (input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  if (E) begin : gb
    wire t [2:0] w;
    assign w = x;
    assign y = w;
  end
endmodule
''', False)
m('D/d08_iface', '''typedef struct packed { logic [3:0] a; logic b; } t;
interface ifc;
  wire t [2:0] w;
endinterface
module dut(input logic [14:0] x, output logic [14:0] y);
  ifc i();
  assign i.w = x;
  assign y = i.w;
endmodule
''', False)
m('D/d09_nested', '''module dut(input logic [11:0] x, output logic [11:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { t s; logic c; } tn;
  wire tn [1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d11_alias', '''module dut(input logic [9:0] x, output logic [9:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef t t2;
  wire t2 [1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d12_vectd', '''module dut(input logic [7:0] x, output logic [7:0] y);
  typedef logic [3:0] v_t;
  wire v_t [1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d13_param', '''module child #(parameter int N = 2) (input logic [5*N-1:0] x, output logic [5*N-1:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [N-1:0] w;
  assign w = x;
  assign y = w;
endmodule
module dut(input logic [14:0] x, output logic [14:0] y, output logic [9:0] z);
  child #(3) c0(.x(x), .y(y));
  child #(2) c1(.x(x[9:0]), .y(z));
endmodule
''', False)
m('D/d14_wor', '''module dut(input logic [9:0] x, output logic [9:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wor t [1:0] w;
  assign w = x;
  assign w = ~x;
  assign y = w;
endmodule
''', False)
m('D/d15_memberread', '''module dut(input logic [9:0] x, output logic [3:0] y, output logic z);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [1:0] w;
  assign w = x;
  assign y = w[1].a;
  assign z = w[0].b;
endmodule
''', False)
m('D/d16_portwire', '''typedef struct packed { logic [3:0] a; logic b; } t;
module dut(input wire t [1:0] x, output wire t [1:0] y);
  assign y = x;
endmodule
''', False)
m('D/d17_bitstruct', '''module dut(input logic [9:0] x, output logic [9:0] y);
  typedef struct packed { bit [3:0] a; bit b; } t;
  wire t [1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
m('D/d18_unit', '''typedef struct packed { logic [3:0] a; logic b; } t;
module dut(input logic [9:0] x, output logic [9:0] y);
  wire t [1:0] w;
  assign w = x;
  assign y = w;
endmodule
''', False)
# E: typedef chains
m('E/e01_three_vec', '''module dut(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e02_three_vec_rev', '''module dut(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] z_t;
  typedef z_t m_t;
  typedef m_t a_t;
  a_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e03_three_dims', '''module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [1:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t [1:0] c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e04_forward', '''module dut(input logic [7:0] a, output logic [7:0] y);
  typedef b_t;
  typedef b_t [1:0] c_t;
  typedef logic [3:0] b_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e05_pkgchain', '''package q;
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
endpackage
module dut(input logic [3:0] a, output logic [3:0] y);
  q::c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e06_pkgchain_import', '''package q;
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t c_t;
endpackage
import q::*;
module dut(input logic [7:0] a, output logic [7:0] y);
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e07_crossscope', '''package q;
  typedef logic [3:0] a_t;
endpackage
module dut(input logic [7:0] a, output logic [7:0] y);
  typedef q::a_t [1:0] b_t;
  typedef b_t c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e08_struct_chain', '''module dut(input logic [4:0] a, output logic [4:0] y);
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  typedef s_t s2_t;
  typedef s2_t s3_t;
  s3_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e09_tp_three', '''module dut #(parameter type T = logic [3:0]) (input logic [3:0] a, output logic [3:0] y);
  typedef T a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e10_tp_override', '''module child #(parameter type T = logic [3:0]) (input logic [15:0] a, output logic [15:0] y);
  typedef T [1:0] p_t;
  typedef p_t [1:0] e_t;
  e_t x;
  assign x = a;
  assign y = x;
endmodule
module dut(input logic [15:0] a, output logic [15:0] y, output logic [15:0] z);
  child #(.T(logic [3:0])) c0(.a(a), .y(y));
  child #(.T(logic [1:0])) c1(.a(a), .y(z));
endmodule
''', False)
m('E/e11_struct_chain_wire', '''module dut(input logic [9:0] a, output logic [9:0] y);
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  typedef s_t s2_t;
  typedef s2_t [1:0] s3_t;
  wire s3_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e12_iface_chain', '''interface ifc;
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t c_t;
  c_t x;
endinterface
module dut(input logic [7:0] a, output logic [7:0] y);
  ifc i();
  assign i.x = a;
  assign y = i.x;
endmodule
''', False)
m('E/e13_gen_chain', '''module dut #(parameter bit E = 1) (input logic [7:0] a, output logic [7:0] y);
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  if (E) begin : gb
    typedef b_t c_t;
    c_t x;
    assign x = a;
    assign y = x;
  end
endmodule
''', False)
m('E/e14_tp_port', '''module child #(parameter type T = logic [3:0]) (input T [1:0] a, output logic [7:0] y);
  typedef T [1:0] p_t;
  p_t x;
  assign x = a;
  assign y = x;
endmodule
module dut(input logic [7:0] a, output logic [7:0] y);
  child c(.a(a), .y(y));
endmodule
''', False)
m('E/e15_tp_struct', '''typedef struct packed { logic [3:0] f; logic g; } s_t;
module child #(parameter type T = s_t) (input logic [9:0] a, output logic [9:0] y);
  typedef T [1:0] pair_t;
  pair_t x;
  assign x = a;
  assign y = x;
endmodule
module dut(input logic [9:0] a, output logic [9:0] y);
  child c(.a(a), .y(y));
endmodule
''', False)
m('E/e16_tp_wire', '''module dut #(parameter type T = logic [3:0]) (input logic [7:0] a, output logic [7:0] y);
  typedef T [1:0] p_t;
  typedef p_t e_t;
  wire e_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
m('E/e17_pkgchain_unp', '''package q;
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
endpackage
module dut(input logic [3:0] a, output logic [3:0] y);
  q::c_t x [2];
  assign x[0] = a; assign x[1] = ~a;
  assign y = x[0] ^ x[1];
endmodule
''', False)
m('E/e18_tp_twoinst_noov', '''module child #(parameter type word_t = logic [7:0]) (input logic [31:0] a, output logic [31:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0] entry_t;
  entry_t e;
  assign e = a;
  assign o = e;
endmodule
module dut(input logic [31:0] a, output logic [31:0] o0, o1);
  child c0(.a(a), .o(o0));
  child c1(.a(~a), .o(o1));
endmodule
''', False)
m('E/e19_tp_out', '''module dut #(parameter type word_t = logic [7:0]) (input logic [15:0] a, output logic [15:0] o);
  typedef word_t [1:0] pair_t;
  typedef pair_t entry_t;
  entry_t e;
  always_comb e = a;
  assign o = e;
endmodule
''', False)
m('E/e20_chain_var', '''module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t c_t;
  c_t x;
  always_comb x = a;
  assign y = x;
endmodule
''', False)
m('E/e21_chain_unpacked', '''module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t x [2];
  assign x[0] = a[3:0]; assign x[1] = a[7:4];
  assign y = {x[1], x[0]};
endmodule
''', False)
m('E/e22_tp_typedef_scalar', '''module dut #(parameter type T = logic) (input logic [1:0] a, output logic [1:0] y);
  typedef T [1:0] p_t;
  p_t x;
  assign x = a;
  assign y = x;
endmodule
''', False)
for k,v in C.items():
    d=os.path.join(R,k); os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(v)
print(len(C))
