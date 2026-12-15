package p;
  class b; endclass
  class t;
    typedef b q_t[$];
  endclass
  class r;
    static function void f();
      int k;
      k = 0;
      begin
        t::q_t all[int];
        k = 1;
      end
    endfunction
  endclass
endpackage
module top; endmodule
