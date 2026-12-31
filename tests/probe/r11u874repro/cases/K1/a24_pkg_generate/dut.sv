// K1: a package class with bodiless extern prototypes, used by a module instantiated in a generate loop
package p;
  class c;
    int x;
    extern function int f(int a);
    extern task t(output int o);
  endclass
endpackage
module m;
  p::c h;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
endmodule
