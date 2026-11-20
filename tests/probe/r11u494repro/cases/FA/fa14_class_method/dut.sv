package p;
  class C;
    function int f(int x);
      int t;
      t = x + 1;
      return t;
    endfunction
    function automatic int g(int x);
      int t;
      t = x + 2;
      return t;
    endfunction
    task automatic h(int x);
      int t;
      t = x;
    endtask
  endclass
endpackage
module dut;
  initial begin p::C c; c = new; void'(c.f(1)); end
endmodule
