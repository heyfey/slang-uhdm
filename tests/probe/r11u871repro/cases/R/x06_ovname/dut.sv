module sub;
  parameter N = 3;
  reg [N + 'd4 : 0] v1;
endmodule
module top;
  sub u();
  sub #(.N(9)) w();
endmodule
