// v11u550 E/ea14_signed_neg
module top(output logic signed [15:0] o);
  enum int {N = -3, M} e;
  assign o = N;
endmodule
