// macro name in a class method and in a package function
`define CLS C
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
class F;
  B o;
  function void mk(int k); o = `CLS::new(k); endfunction
endclass
module top();
  F f;
  initial begin f = new; f.mk(1); end
endmodule
