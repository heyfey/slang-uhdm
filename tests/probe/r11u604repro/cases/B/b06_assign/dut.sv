module top (output logic [7:0] o);
  assign o = $bits(struct packed { int x; shortint y; });
endmodule
