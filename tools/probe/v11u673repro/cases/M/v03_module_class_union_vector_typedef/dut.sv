package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef union packed { logic [2:0] u; logic [2:0] v; } U;
  typedef logic [3:0] n_t;
endpackage
class C;
  function void f1(output p::S x);
    x = '0;
  endfunction
  function void f2(output p::S [1:0] y);
    y = '0;
  endfunction
endclass
module top(output p::S [1:0] o, output p::U [1:0] w, output p::n_t [1:0] n);
  import p::*;
  function automatic void f1(output S x, output U u, output n_t k);
    x = '0; u = '0; k = '0;
  endfunction
  function automatic void f2(output S [1:0] y, output U [1:0] u, output n_t [1:0] k);
    y = '0; u = '0; k = '0;
  endfunction
  always_comb f2(o, w, n);
endmodule
