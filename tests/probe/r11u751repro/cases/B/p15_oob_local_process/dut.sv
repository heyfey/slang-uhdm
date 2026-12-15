package p;
  class c;
    extern function void f();
  endclass
  function void c::f();
    process q;
    q = process::self();
  endfunction
endpackage
module top; endmodule
