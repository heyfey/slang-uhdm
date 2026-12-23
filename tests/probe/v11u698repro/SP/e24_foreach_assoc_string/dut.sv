class types;
  typedef int e_t[string];
  e_t m;
  function void f();
    foreach (m[k]) m[k] = 0;
  endfunction
endclass
module top; initial begin types p = new; end endmodule
