class C;
  int r;
  task t(int a = 1, int b = 2); r = a + b; endtask
  function void f();
    fork t(, 2); join_none
  endfunction
endclass
module top;
  C o;
  initial begin o = new; o.f(); end
endmodule
