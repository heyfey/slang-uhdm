package p;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
module m(output p::E [1:0] o);
  import p::*;
  function automatic void f2(output E [1:0] y, input E [1:0] i = '0);
    y = i;
  endfunction
  always_comb f2(o);
endmodule
module top(output p::E [1:0] a, output p::E [1:0] b);
  m u1(.o(a));
  m u2(.o(b));
endmodule
