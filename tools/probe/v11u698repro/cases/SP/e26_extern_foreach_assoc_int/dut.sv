class types;
  typedef bit e_t[int];
  extern function void f(output e_t m);
endclass
function void types::f(output e_t m);
  foreach (m[k]) m[k] = 0;
endfunction
module top; initial begin types p = new; end endmodule
