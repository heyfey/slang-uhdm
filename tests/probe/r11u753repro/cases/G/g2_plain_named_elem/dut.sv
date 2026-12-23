package p;
  class ph;
    typedef int I;
    typedef I tab_t[string];
    static function bit check(ref tab_t strtab, input string s);
      return strtab.exists(s);
    endfunction
  endclass
endpackage
module top; endmodule
