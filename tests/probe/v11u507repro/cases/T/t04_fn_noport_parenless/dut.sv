package p;
  function automatic int f;
    int k = 3;
    int j = k;
    return j;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
