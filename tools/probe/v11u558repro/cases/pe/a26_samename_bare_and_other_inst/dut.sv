module sub(.a(a), .b(c));
  input a;
  input [1:0] c;
endmodule
module top(input logic x, input logic [1:0] y);
  sub u(.a(x), .b(y));
endmodule
