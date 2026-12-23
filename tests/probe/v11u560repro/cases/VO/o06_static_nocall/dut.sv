class C;
  int x;
  extern static task st(int a);
  extern virtual task vt(output int o);
  extern function int f(int a);
  extern task t();
  extern function new();
endclass
task C::st(int a); endtask
function int C::f(int a); return a + x; endfunction
task C::vt(output int o); o = x; endtask
function C::new(); x = 1; endfunction
task C::t(); x = 2; endtask
module top;
  C c;
  int o;
  initial begin c = new; c.t(); c.vt(o); end
endmodule
