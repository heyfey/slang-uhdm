package p;
  parameter int PP = 3;
  function int pf(int a); return a; endfunction
  class holder; function new(string x); endfunction endclass
  class b0; int bp; static int sp; endclass
  class c extends b0;
    string ps;
    int pk;
    static int spk;
    rand int ra;
    constraint cc { {ra, pk} != 0; }
    function string f(string s, int n);
      int k;
      string t;
      int q[$];
      holder h;

      return t;
    endfunction
  endclass
endpackage
module top; endmodule
