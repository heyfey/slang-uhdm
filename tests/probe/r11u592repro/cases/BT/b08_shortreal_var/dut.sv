module top (output logic [31:0] q);
  shortreal r;
  localparam int B = $bits(r);
  assign q = B;
endmodule
