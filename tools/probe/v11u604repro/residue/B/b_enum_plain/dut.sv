module top (output logic [31:0] o);
  localparam p = $bits(enum {A2, B2});
  assign o = p;
endmodule
