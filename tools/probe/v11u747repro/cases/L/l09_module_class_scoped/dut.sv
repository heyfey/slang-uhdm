package p;
  class c;
    typedef int q_t[$];
  endclass
endpackage
module top;
  class d;
    function void f();
      p::c::q_t loc;
      loc.push_back(1);
    endfunction
  endclass
endmodule
