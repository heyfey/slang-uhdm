module top(output logic signed [7:0] o);
  assign o = -8'sd3 ^ 8'sd1;
endmodule
