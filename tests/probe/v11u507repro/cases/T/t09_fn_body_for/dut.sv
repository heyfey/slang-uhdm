package p;
  function automatic int f;
    input int a;
    int k = a;
    for (int i = 0; i < 2; i++) k++;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
