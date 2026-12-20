package p;
  int v = 7;
  bit found;
endpackage
package p2;
  import p::*;
  function automatic int g(); return v; endfunction
endpackage
module top;
  initial $display(p2::g());
endmodule
