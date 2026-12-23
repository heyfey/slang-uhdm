package p;
  class c;
    typedef int q_t[$];
    extern function new();
  endclass
  function c::new();
    q_t loc;
    loc.push_back(1);
  endfunction
endpackage
module top; endmodule
