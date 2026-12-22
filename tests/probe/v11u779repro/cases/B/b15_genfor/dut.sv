// § xorReduceRecurses779
module sub #(parameter R = 4'b0)(input a, input [3:0] n, output [3:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = (a ^ a) ^ R[i];
  end
endmodule
module top(input a, input [3:0] n, output [3:0] o);
  sub uP(.a(a), .n(n), .o(o));
endmodule
