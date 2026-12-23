module top (output logic [7:0] o);
  localparam p = $bits(struct { int x; shortint y; });
  assign o = p;
endmodule
