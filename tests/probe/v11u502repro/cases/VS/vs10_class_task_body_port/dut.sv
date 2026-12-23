// v11u502 VS: a class task with a body-declared port, queue local and initialised local.
package p;
  class C;
    int n;
    task t;
      input int x;
      int q [$];
      int k = 2;
      q.push_back(x * k);
      n = q[0];
    endtask
  endclass
endpackage
module top;
  import p::*;
  C c;
  initial begin c = new; c.t(3); end
endmodule
