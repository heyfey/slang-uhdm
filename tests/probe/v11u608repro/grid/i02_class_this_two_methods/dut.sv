class c;
  int v;
  function void set(int x); this.v = x; endfunction
  function int get(); return this.v; endfunction
endclass
module top;
  c a; int r;
  initial begin a = new; a.set(3); r = a.get(); end
endmodule
