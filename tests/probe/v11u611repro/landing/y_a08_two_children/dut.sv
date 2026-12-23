module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  struct packed { d_t a; logic b; } v;
  assign v = x;
  assign y = v;
endmodule
module mid (input logic [4:0] x, output logic [4:0] y, output logic [6:0] z);
  sub u (.x(x), .y(y));
  sub #(.W(6)) w (.x({2'b0, x}), .y(z));
endmodule
module dut;
  mid u ();
  mid w ();
endmodule
