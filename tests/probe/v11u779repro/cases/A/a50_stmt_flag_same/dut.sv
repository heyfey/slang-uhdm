// § reduceInvalidStopsLaterSelects779
module sub #(parameter R = 4'b0, parameter Q = 4'b0)(input a, input [3:0] n, output o, output o2);
  assign o = (((a & a) & 1'b0) & R[0]) | ((a & a) & Q[0]);
  assign o2 = 1'b0;
endmodule
module top(input a, input [3:0] n, output o, output o2);
  sub uP(.a(a), .n(n), .o(o), .o2(o2));
endmodule
