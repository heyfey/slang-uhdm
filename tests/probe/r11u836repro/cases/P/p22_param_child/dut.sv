module sub(a, b);
  parameter W = 2;
  (* k = 8'hA5 *)
  input [W-1:0] a;
  wire [W-1:0] a;
  output [W-1:0] b;
  wire [W-1:0] b;
  assign b = a;
endmodule
module top(input [3:0] x, output [3:0] y);
  sub #(.W(4)) u(.a(x), .b(y));
endmodule
