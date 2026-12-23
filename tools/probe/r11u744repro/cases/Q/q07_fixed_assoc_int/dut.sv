package p;
  class b; endclass
  class t;
    typedef b q_t[2];
  endclass
  class r;

    static function void f();
      t::q_t all[int];
    endfunction
  endclass
endpackage
module top; endmodule
