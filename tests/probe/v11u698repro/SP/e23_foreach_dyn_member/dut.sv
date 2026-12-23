class types;
  typedef logic [3:0] e_t[];
  e_t m;
  function void f();
    foreach (m[k]) m[k] = 0;
  endfunction
endclass
module top; initial begin types p = new; end endmodule
