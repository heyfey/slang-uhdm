module top (output logic [31:0] q);
  localparam int B = $bits(time);
  assign q = B;
endmodule
