interface bif #(parameter type T = logic) (input logic clk);
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module dut (input logic clk, output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b (.clk(clk));
  c u (.inp(b), .o(o));
endmodule
