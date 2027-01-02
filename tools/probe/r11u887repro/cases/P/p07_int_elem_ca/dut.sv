module top(output [7:0] o);
  localparam int A [2:0] = '{30, 10, 0};
  assign o = A[2];
endmodule
