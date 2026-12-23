module top (output logic [31:0] q);
  typedef struct { shortreal r; int b; } s_t;
  s_t s;
  assign s = '{r: 2, b: 3};
  assign q = 0;
endmodule
