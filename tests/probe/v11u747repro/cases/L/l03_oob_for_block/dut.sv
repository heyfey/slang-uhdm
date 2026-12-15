package p;
  class c;
    typedef int q_t[$];
    extern function void f();
  endclass
  function void c::f();
    for (int i = 0; i < 2; i++) begin
      q_t loc;
      loc.push_back(i);
    end
  endfunction
endpackage
module top; endmodule
