class C;
  typedef int my_t;
  extern task t(output my_t o);
  extern function my_t f();
  extern virtual task vt();
endclass
task C::t(output my_t o); o = 1; endtask
function C::my_t C::f(); return 2; endfunction
task C::vt(); endtask
class D extends C;
  extern virtual task vt();
endclass
task D::vt(); super.vt(); endtask
module top;
  D d;
  int o;
  initial begin d = new; d.t(o); d.vt(); end
endmodule
