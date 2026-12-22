// § reduceInvalidStopsLaterSelects779
module sub #(parameter R = 4'b0, parameter Q = 4'b0)(input a, input [3:0] n, output o, output o2);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o = ((a & a) & 1'b0) & R[i];
  end
  assign o2 = 1'b0;
endmodule
module top(input a, input [3:0] n, output o, output o2);
  sub uP(.a(a), .n(n), .o(o), .o2(o2));
endmodule
