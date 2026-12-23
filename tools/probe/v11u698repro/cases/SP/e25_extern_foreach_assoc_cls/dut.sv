class node; int v; endclass
class types;
  typedef bit e_t[node];
  extern function void f(output e_t m);
endclass
function void types::f(output e_t m);
  foreach (m[k]) m.delete(k);
endfunction
module top; initial begin types p = new; end endmodule
