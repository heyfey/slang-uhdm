module top (output logic [7:0] o);
  struct packed { int x; shortint y; } s;
  localparam p = $bits(s);
  assign o = p;
endmodule
