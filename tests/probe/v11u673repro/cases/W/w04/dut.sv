package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
endpackage
interface ifc;
  import p::*;
  S [1:0] v;
  task automatic t2(output S [1:0] y);
    y = '0;
  endtask
  function automatic void f1(output S x);
    x = '0;
  endfunction
endinterface
module top;
  ifc i1();
  ifc i2();
  initial i1.t2(i2.v);
endmodule
