package p;
  function automatic int f;
    input int a;
    logic [7:0] v = 8'hff;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
