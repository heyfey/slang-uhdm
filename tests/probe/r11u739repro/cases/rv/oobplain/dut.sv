package p;
  class C;
    extern function bit [63:0] f();
  endclass
  function bit [63:0] C::f();
    f = 0;
  endfunction
endpackage
module top;
endmodule
