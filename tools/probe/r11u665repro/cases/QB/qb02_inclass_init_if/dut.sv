class C;
  int q[$];
  function void f();
    int b = q.size();
    if (b != 0) q.delete();
  endfunction
endclass
module top;
  initial begin C c = new; c.f(); end
endmodule
