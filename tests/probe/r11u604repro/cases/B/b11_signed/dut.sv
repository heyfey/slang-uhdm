module top (output logic [7:0] o);
  localparam p = $bits(struct packed signed { int x; shortint y; });
  assign o = p;
endmodule
