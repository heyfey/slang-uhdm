package p;
  typedef logic [1:0][15:0] a_t;
  parameter a_t P = '{'0, '1};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
