// § xorReduceRecurses779
module sub #(parameter R = 4'b0)(input a, input [3:0] n, output [3:0] o);
  if (1) begin : g
    assign o = (a ^ a) ^ R[0];
  end
endmodule
module top(input a, input [3:0] n, output [3:0] o);
  sub uP(.a(a), .n(n), .o(o));
endmodule
