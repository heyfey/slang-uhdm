package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
  class r;
    task tk();
      t::q_t all[int];
      int k;
      k = 0;
    endtask
  endclass
endpackage
module top; endmodule
