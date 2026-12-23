`include "cls.svh"
module child #(parameter type T = C) ();
  T h;
endmodule
module top;
  child c ();
endmodule
