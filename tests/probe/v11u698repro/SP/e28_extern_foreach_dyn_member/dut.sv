class types;
  typedef bit e_t[];
  e_t m;
  extern function void f();
endclass
function void types::f();
  foreach (m[k]) m[k] = 0;
endfunction
module top; initial begin types p = new; end endmodule
