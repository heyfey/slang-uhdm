package p;
  class c;
    typedef bit q_t[c];
  endclass
  class d;
    static function void f();
      c::q_t loc;
      loc.delete();
    endfunction
  endclass
endpackage
module top; endmodule
