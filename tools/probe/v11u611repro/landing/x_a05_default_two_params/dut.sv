module mid #(parameter int W = 4, parameter int V = 2, parameter type d_t = logic [W+V-1:0]) (input logic [W+V:0] x, output logic [W+V:0] y);
  struct packed { d_t a; logic b; } v;
  assign v = x;
  assign y = v;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
