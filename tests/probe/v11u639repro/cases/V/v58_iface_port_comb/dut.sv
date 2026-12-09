typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
interface ifc; l2_t s; endinterface
module sub (ifc p);
  always_comb p.s = l2_t'{a: 4'd5, default: '0};
endmodule
module dut (output logic [7:0] o);
  ifc i();
  sub u(.p(i));
  assign o = i.s;
endmodule
