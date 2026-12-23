module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  struct { d_t a; logic b; } v;
  assign v.a = x[W-1:0]; assign v.b = x[W];
  assign y = {v.b, v.a};
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
