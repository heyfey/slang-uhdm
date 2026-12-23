package p1;
  typedef logic [7:0] byte_t;
  byte_t bv;
endpackage
module top(output logic [7:0] o);
  import p1::bv;
  assign o = bv;
endmodule
