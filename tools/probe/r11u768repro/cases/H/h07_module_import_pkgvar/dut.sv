package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  rt::q_t pv;
endpackage
module top;
  import up::*;
endmodule
