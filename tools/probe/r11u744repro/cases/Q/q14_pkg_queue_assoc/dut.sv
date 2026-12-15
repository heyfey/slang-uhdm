package p;
  class b; endclass
  typedef b q_t[$];
  class r;
    static function void f();
      q_t all[int];
    endfunction
  endclass
endpackage
module top; endmodule
