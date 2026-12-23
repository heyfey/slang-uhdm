// class property initializer with a typed constructor
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
class F;
  B o = C::new(3);
endclass
module top();
  F f;
  initial begin f = new; $display(f.o.s); end
endmodule
