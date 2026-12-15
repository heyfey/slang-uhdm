package p;
  parameter int PP = 3;
  function int pf(int a); return a; endfunction
  class holder; function new(string x); endfunction endclass
  class b0; int bp; static int sp; endclass
  class c #(int W = 1) extends b0;
    string ps;
    int pk;
    static int spk;
    rand int ra;

    function string f(string s, int n);
      int k;
      string t;
      int q[$];
      holder h;
      if ({n, n} == 0) t = s;
      return t;
    endfunction
  endclass
endpackage
module top; endmodule
