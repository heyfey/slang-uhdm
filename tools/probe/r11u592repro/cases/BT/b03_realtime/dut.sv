module top (output logic [31:0] q);
  localparam int B = $bits(realtime);
  assign q = B;
endmodule
