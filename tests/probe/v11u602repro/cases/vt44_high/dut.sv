module top(output logic o);
  localparam int A [2] = '{1, 2};
  localparam bit [$high(A):0] P = 2'b01;
  assign o = P[0];
endmodule
