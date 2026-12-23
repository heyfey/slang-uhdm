// § xorReduceRecurses779
module sub #(parameter R = 4'b0)(input a, input [3:0] n, output [3:0] o);
  assign o = ((a ^ a) ^ R[0]) == 1'b0;
endmodule
module top(input a, input [3:0] n, output [3:0] o);
  sub uP(.a(a), .n(n), .o(o));
endmodule
