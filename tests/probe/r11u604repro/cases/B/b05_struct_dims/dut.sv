module top (output logic [7:0] o);
  localparam p = $bits(struct packed { int x; shortint y; } [1:0]);
  assign o = p;
endmodule
