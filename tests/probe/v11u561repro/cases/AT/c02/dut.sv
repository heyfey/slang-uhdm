// a macro writing the whole statement over two lines, and a scoped name from a macro
`define ASSIGN(L, T) \
  L = T::new(1)
`define PC pk::C
package pk;
  class B; int s = 2; endclass
  class C extends B; function new(int v); s = v; endfunction endclass
endpackage
module top();
  pk::B o, p;
  initial begin
    `ASSIGN(o, pk::C);
    p = `PC::new(2);
  end
endmodule
