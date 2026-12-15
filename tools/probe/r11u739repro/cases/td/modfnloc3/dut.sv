package p;
  typedef logic [8-1:0] T;
endpackage
module m;
  import p::*;
  function automatic T f(T x);
    T y;
    y = x;
    return y;
  endfunction
  logic [7:0] o;
  assign o = f(8'd3);
endmodule
module top;
  m u1();
  m u2();
  m u3();
endmodule
