package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
endpackage
module top;
  p::t::q_t all[int];
endmodule
