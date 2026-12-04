// C::new inside a class method, actual is a formal
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
class F;
  B o;
  function void mk(int k);
    o = C::new(k);
  endfunction
endclass
module top();
  F f;
  initial begin f = new; f.mk(4); $display(f.o.s); end
endmodule
