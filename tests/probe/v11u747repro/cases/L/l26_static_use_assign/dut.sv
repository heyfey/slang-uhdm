package p;
  class ph;
    typedef int q_t[$];
  endclass
  class o;
    static function void f();
      ph::q_t loc;
      int k;
      k = loc.size();
    endfunction
  endclass
endpackage
module top; endmodule
