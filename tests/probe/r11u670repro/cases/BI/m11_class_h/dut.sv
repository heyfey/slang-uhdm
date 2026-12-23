package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
import p::*;
class C;
  function int g();
    return f();
  endfunction
endclass
module top;
  initial begin C c = new; void'(c.g()); end
endmodule
