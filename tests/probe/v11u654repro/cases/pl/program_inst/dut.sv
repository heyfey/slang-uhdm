program prg;
  typedef enum {A0, A1, A2} k_t;
  k_t v[2] = '{A2, A1};
endprogram
module top;
  prg p();
endmodule
