package p;
  class ph #(type T=int);
    typedef T tab_t[string];
    static function bit check(ref tab_t strtab, input string s);
      return strtab.exists(s);
    endfunction
  endclass
  class u;
    function void f();
      ph#(int)::tab_t t;
      void'(ph#(int)::check(t, "a"));
    endfunction
  endclass
endpackage
module top; endmodule
