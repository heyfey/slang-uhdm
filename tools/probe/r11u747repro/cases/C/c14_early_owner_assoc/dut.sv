package p;
  class b; endclass
  class g #(type T = int); endclass
  class a;
    typedef b q_t[$];
  endclass
  class r;
    static function void f();
      a::q_t all[int];
      int k;
      k = 0;
    endfunction
  endclass
endpackage
module top; endmodule
