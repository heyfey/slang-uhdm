// § forInitPathBaseLhs825: a struct member through `this` as the for-init target
module top(output int o);
  class c;
    struct { int a; } st;
    function int run(); int n = 0; for (this.st.a = 0; this.st.a < 3; this.st.a++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
