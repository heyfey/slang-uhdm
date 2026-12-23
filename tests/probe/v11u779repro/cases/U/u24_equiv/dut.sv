// § reduceInvalidStopsLaterSelects779
module sub #(parameter R = 4'b0)(input [3:0] n, output o);
  assign o = ((1'b1 <-> 1'b1) & R[0]) & n[0];
endmodule
module top(input [3:0] n, output o);
  sub uP(.n(n), .o(o));
endmodule
