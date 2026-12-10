interface ifc;
  typedef enum {A0, A1, A2} k_t;
  k_t v[2] = '{A2, A1};
endinterface
module top;
  ifc u();
endmodule
