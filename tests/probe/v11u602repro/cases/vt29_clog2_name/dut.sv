module top(output logic o);
  localparam int N = 4;
  localparam bit [$clog2(N):0] P = 3'b101;
  assign o = P[0];
endmodule
