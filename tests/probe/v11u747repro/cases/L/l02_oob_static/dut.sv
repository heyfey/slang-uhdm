package p;
  class c;
    typedef int q_t[$];
    extern static function void f();
  endclass
  function void c::f();
    q_t loc;
    loc.push_back(1);
  endfunction
endpackage
module top; endmodule
