module top (output logic [31:0] o);
  localparam p = $bits(enum logic [2:0] {A, B, C});
  assign o = p;
endmodule
