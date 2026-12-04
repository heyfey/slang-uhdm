// $unit scoped class name
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  B o;
  initial o = $unit::C::new(1);
endmodule
