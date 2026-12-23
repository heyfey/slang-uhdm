package p;
  function automatic int f;
    input int a;
    int qq[$] = {1};
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
