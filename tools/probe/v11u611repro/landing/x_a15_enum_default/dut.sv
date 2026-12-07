module mid #(parameter int W = 2, parameter type d_t = enum logic [W-1:0] { A, B }) (input logic [W:0] x, output logic [W:0] y);
  struct packed { d_t a; logic b; } v;
  assign v = x;
  assign y = v;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
