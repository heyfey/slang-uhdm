// C::new written by a macro
`define MK(T, V) T::new(V)
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  B o;
  initial begin
    o = `MK(C, 9);
    $display(o.s);
  end
endmodule
