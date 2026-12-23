package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
class C;
  function int g();
    import p::*;
    return f();
  endfunction
endclass
module top;
  initial begin C c = new; void'(c.g()); end
endmodule
