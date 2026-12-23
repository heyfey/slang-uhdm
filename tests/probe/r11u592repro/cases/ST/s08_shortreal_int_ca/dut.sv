module top (output logic [31:0] q);
  typedef struct { shortreal r; int b; } s_t;
  s_t s;
  assign s = '{1.5, 2};
  assign q = 0;
endmodule
