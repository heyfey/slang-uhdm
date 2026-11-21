interface ifc;
  enum {A, B} s;
  int w;
  assign w = $bits(s);
endinterface
module top (output int o);
  ifc i();
  assign o = i.w;
endmodule
