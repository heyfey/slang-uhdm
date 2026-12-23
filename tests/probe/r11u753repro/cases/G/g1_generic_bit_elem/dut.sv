package p;
  class ph #(type T=int);
    typedef bit tab_t[string];
    static function bit check(ref tab_t strtab, input string s);
      return strtab.exists(s);
    endfunction
  endclass
endpackage
module top; endmodule
