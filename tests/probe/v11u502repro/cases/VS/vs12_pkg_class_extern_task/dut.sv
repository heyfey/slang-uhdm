// v11u502 VS: an extern class task defined outside the class, paren-less, initialised and array locals.
package p;
  class C;
    int n;
    extern task run;
  endclass
  task C::run;
    int k = 4;
    int fx [3];
    fx[0] = k;
    n = fx[0];
  endtask
endpackage
module top;
  import p::*;
  C c;
  initial begin c = new; c.run(); end
endmodule
