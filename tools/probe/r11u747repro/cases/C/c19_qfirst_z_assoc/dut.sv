package p;
  class b; endclass
  class g #(type T = int); endclass
  class t;
    typedef b a_t[$]; typedef b z_t;
  endclass
  class r;
    static function void f();
      t::z_t all[int];
      int k;
      k = 0;
    endfunction
  endclass
endpackage
module top; endmodule
