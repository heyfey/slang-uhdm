module top(output logic [7:0] o);
  enum logic signed [7:0] {N0 = -8'sd3, N1} nv;
  assign nv = N0;
  assign o = nv;
endmodule
