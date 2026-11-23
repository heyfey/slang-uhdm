package p;
  function int f(); return 1; endfunction
endpackage
module top;
  import p::*;
  int x;
  initial x = f();
endmodule
