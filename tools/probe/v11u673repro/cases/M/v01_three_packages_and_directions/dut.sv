package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
endpackage
package q;
  import p::*;
  function automatic void f1(output S x);
    x = '0;
  endfunction
endpackage
package r;
  import p::*;
  function automatic void f2(output S [1:0] y, input S [1:0] i, inout S [1:0] io);
    y = i ^ io;
  endfunction
  task automatic t2(output S [2:0] y);
    y = '0;
  endtask
endpackage
module top(output p::S [1:0] o);
  p::S [1:0] io;
  always_comb r::f2(o, '0, io);
endmodule
