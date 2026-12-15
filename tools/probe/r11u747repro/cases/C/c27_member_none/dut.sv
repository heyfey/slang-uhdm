package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
  class r;
    t::q_t m;
  endclass
endpackage
module top; endmodule
