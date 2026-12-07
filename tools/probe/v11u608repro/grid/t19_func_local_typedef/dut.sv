package p;
  typedef logic [3:0] w_t;
  function automatic w_t f(w_t i);
    typedef logic [7:0] w_t;
    w_t t; t = {4'h0, i}; return t[3:0];
  endfunction
endpackage
module top;
  import p::*;
  w_t o;
  assign o = f(4'h3);
endmodule
