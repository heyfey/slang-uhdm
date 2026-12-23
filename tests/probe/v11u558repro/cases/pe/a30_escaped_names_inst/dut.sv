module sub(.\p+ (\q- ), .y(\r* [1:0]));
  input \q- ;
  output [3:0] \r* ;
  assign \r* = {4{\q- }};
endmodule
module top(input logic x, output logic [1:0] y);
  sub u(.\p+ (x), .y(y));
endmodule
