package p;
  class ph;
    typedef int q_t[$];
  endclass
  class o;
    static function void f();
      ph::q_t loc;
      int k;
      k = 0;
      loc.delete();
    endfunction
  endclass
endpackage
module top; endmodule
