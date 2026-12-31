module sub;
  parameter W = 5;
  parameter [3:0] V = 4'b1010;
  parameter Z = 1;
  parameter A1 = Z ? W : 7;
  parameter A2 = Z ? (Z ? V : 2) : 7;
  parameter A3 = !Z ? 7 : W;
  localparam A4 = Z ? 3'b101 : W;
endmodule
module top;
  sub u();
  sub #(.Z(0)) v();
  sub #(.W(9)) w();
endmodule
