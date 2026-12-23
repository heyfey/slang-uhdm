package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
  class r;
    t::q_t all[int];
    static function void f();

    endfunction
  endclass
endpackage
module top; endmodule
