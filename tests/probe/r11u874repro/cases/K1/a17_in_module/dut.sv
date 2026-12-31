// K1: an extern function prototype with no out-of-block body, in a module
module top;
  class c;
    extern function int f(int a);
  endclass
  c h;
endmodule
