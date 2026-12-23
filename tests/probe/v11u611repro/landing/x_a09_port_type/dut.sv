module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output struct packed { d_t a; logic b; } y);
  assign y = x;
endmodule
module dut;
  mid u ();
  mid #(.W(6)) w ();
endmodule
