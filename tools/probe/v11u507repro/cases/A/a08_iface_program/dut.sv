package p;
  function automatic int f;
    input int a;
    int k = a + 1;
    static int s = 5;
    f = k + s;
  endfunction
endpackage
package q;
  import p::*;
endpackage
interface ifc;
  import p::*;
endinterface
program pg;
  import p::*;
endprogram
module top; ifc i(); pg g(); endmodule
