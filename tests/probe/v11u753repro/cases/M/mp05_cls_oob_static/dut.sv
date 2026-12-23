package p;
  class c;
    extern function void f();
  endclass
  function void c::f();
    static int a[string][$];
    $display(0);
  endfunction
endpackage
module top;
endmodule
