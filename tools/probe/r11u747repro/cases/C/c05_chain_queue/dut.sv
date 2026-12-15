package p;
  class b; endclass
  class g #(type T = int); endclass
  class t;
    typedef b h_t; typedef h_t q_t[$];
  endclass
  class r;
    static function void f();
      t::q_t v[2];
      int k;
      k = 0;
    endfunction
  endclass
endpackage
module top; endmodule
