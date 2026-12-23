// C::new as an actual of a call
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  function automatic int rd(B b); return b.s; endfunction
  initial $display(rd(C::new(12)));
endmodule
