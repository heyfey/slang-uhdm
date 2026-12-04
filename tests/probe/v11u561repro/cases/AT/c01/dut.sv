// macro with a parameterized class argument and a nested macro
`define MK(T, V) T::new(V)
`define MK2(V) `MK(C#(2), V)
class B; int s = 2; endclass
class C #(int K = 1) extends B; function new(int v); s = v + K; endfunction endclass
module top();
  B o, p;
  initial begin
    o = `MK(C#(3), 1);
    p = `MK2(5);
  end
endmodule
