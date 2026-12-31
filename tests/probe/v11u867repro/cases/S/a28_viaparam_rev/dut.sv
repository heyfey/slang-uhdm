module top(output [15:0] o);
  parameter [15:0] Q = "ab";
  parameter P = Q;
  assign o = P;
endmodule
