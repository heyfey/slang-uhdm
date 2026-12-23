module top (output logic [31:0] q);
  localparam int B = $bits(real);
  assign q = B;
endmodule
