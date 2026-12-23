module top (output logic [31:0] q);
  localparam int B = $bits(shortreal);
  assign q = B;
endmodule
