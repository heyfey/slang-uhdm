package p;
  class ph;
    typedef int q_t[$];
  endclass
  class o;
    static function void f();
      begin : b
        ph::q_t loc;
        loc.delete();
      end
    endfunction
  endclass
endpackage
module top; endmodule
