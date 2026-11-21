interface ifc;
  typedef enum {A, B} e_t;
  e_t s;
  int w;
  assign w = $bits(s);
endinterface
module top (output int o);
  ifc i();
  assign o = i.w;
endmodule
