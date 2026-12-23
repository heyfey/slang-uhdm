module top (output logic [7:0] o);
  typedef struct packed { int x; shortint y; } t;
  localparam p = $bits(t);
  assign o = p;
endmodule
