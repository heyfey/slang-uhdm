package p;
  typedef struct { int a; int b; } us_t;
  function automatic int f;
    input int a;
    us_t v = '{1, 2};
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
