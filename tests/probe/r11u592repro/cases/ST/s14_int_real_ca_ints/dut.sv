module top (output logic [31:0] q);
  typedef struct { int b; real r; } s_t;
  s_t s;
  assign s = '{2, 3};
  assign q = 0;
endmodule
