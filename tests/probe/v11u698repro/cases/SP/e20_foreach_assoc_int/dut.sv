class types;
  typedef bit e_t[int];
  function void f(output e_t m);
    foreach (m[k]) m[k] = 0;
  endfunction
endclass
module top; initial begin types p = new; end endmodule
