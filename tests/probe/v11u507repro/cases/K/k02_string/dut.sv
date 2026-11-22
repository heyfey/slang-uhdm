package p;
  function automatic int f;
    input int a;
    string s = "abc";
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
