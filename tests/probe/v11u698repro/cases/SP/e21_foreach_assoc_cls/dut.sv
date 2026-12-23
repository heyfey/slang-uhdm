class node; int v; endclass
class types;
  typedef bit e_t[node];
  function void f(output e_t m);
    foreach (m[k]) m.delete(k);
  endfunction
endclass
module top; initial begin types p = new; end endmodule
