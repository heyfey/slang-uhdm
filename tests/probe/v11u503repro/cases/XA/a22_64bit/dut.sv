module top(output logic [63:0] o);
  assign o = 64'hFFFF_FFFF_FFFF_FFFF ^ 64'h1;
endmodule
