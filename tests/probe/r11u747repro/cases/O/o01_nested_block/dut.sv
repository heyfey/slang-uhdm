package p;
  class ph;
    typedef int q_t[$];
    extern function void f();
  endclass
  function void ph::f();
    begin : b
      q_t loc;
      loc.delete();
    end
  endfunction
endpackage
module top; endmodule
