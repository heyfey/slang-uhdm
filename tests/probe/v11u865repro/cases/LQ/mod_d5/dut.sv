module top(output [7:0] o);
  parameter N = 3;
  localparam [N-1:0] X = 'd5;
  assign o = X;
endmodule
