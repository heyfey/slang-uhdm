// K1: an extern constructor and function without bodies, the class used by a module
class c;
  int x;
  extern function new(int v);
  extern function int f(int a);
endclass
module top;
  c h;
  initial h = null;
endmodule
