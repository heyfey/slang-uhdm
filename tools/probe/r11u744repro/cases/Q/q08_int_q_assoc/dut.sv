package p;
  class b; endclass
  class t;
    typedef int q_t[$];
  endclass
  class r;

    static function void f();
      t::q_t all[int];
    endfunction
  endclass
endpackage
module top; endmodule
