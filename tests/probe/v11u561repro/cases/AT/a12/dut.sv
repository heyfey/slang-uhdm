// struct field / hierarchical left side, and two modules instantiated twice
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module sub();
  B o;
  initial o = C::new(9);
endmodule
module top();
  sub u1();
  sub u2();
  B h;
  initial h = C::new(1);
endmodule
