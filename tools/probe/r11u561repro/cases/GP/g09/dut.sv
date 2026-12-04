// C::new as a module-level variable initializer
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  B o = C::new(8);
  initial $display(o.s);
endmodule
