package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  rt::q_t rq;
endpackage
package ap;
  import up::*;
  class mycomp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
