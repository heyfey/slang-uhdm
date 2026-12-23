package p;
  class b; endclass
  class r;
    typedef b q_t[$];
    static function void f();
      q_t all[int];
    endfunction
  endclass
endpackage
module top; endmodule
