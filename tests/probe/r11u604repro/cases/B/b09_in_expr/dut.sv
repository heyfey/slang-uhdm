module top (output logic [7:0] o);
  localparam p = $bits(struct packed { int x; shortint y; }) + 1;
  assign o = p;
endmodule
