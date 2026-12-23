package p;
  class c;
    typedef int q_t[$];
  endclass
  class d extends c;
    function void f();
      c::q_t loc;
      loc.push_back(1);
    endfunction
  endclass
endpackage
module top; endmodule
