interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (input logic clk, bif inp, output logic o);
  always_ff @(posedge clk) o <= ^inp.u;
endmodule
module dut (input logic clk, output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.clk(clk), .inp(b), .o(o));
endmodule
