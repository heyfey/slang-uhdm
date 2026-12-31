module sub;
  parameter N = 3;
  parameter M = 2;
  reg [N + 'd4 : 0] v1;
  reg [M + 'd4 : 0] v2;
endmodule
module top;
  sub u();
  defparam u.N = 9;
endmodule
