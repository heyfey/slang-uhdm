package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
  class r;
    static function void f();
      t::q_t all[int][string];
      int k;
      k = 0;
    endfunction
  endclass
endpackage
module top; endmodule
