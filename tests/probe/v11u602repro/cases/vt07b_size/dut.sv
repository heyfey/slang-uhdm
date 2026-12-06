module top(output logic o);
  localparam int A [2] = '{1, 2};
  localparam bit [$size(A):0] P = 3'b101;
  assign o = P[0];
endmodule
