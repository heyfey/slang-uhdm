module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  union packed { struct packed { d_t a; logic b; } s; logic [W:0] r; } v;
  assign v = x;
  assign y = v;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
