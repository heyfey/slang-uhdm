package p;
  typedef logic [8-1:0] T;
endpackage
module top;
  import p::*;
  function automatic T f(T x);
    T y;
    T z;
    y = x;
    z = y;
    return z;
  endfunction
  logic [7:0] o;
  assign o = f(8'd3);
endmodule
