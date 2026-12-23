module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type e_t = logic [W:0]) (input logic [2*W:0] x, output logic [2*W:0] y);
  struct packed { d_t a; e_t b; } v;
  assign v = x;
  assign y = v;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
