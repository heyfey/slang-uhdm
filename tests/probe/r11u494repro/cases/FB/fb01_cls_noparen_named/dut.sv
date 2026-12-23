package p;
  typedef struct packed { logic [3:0] a; } box_t;
  class E; int v; endclass
  class C;
    function automatic int f;
      box_t r;
      E e;
      int t;
      r = 1;
      t = r;
      return t;
    endfunction
    function int g;
      box_t r;
      int t;
      r = 2;
      t = r;
      return t;
    endfunction
  endclass
endpackage
module dut;
  initial begin p::C c; c = new; void'(c.f()); end
endmodule
