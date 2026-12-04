// two typed constructors on one line and in a ternary-free sequence; parameterized base
class B #(int K = 1); int s = K; endclass
class C #(int K = 2) extends B #(K); function new(int v); s = v; endfunction endclass
module top();
  B #(2) o; B #(3) p;
  initial begin o = C::new(1); p = C#(3)::new(2); end
endmodule
