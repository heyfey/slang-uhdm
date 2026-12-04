// type parameter class, named and positional
class B; int s = 2; endclass
class C #(type T = int, int N = 2) extends B;
  T t;
  function new(T v); t = v; s = N; endfunction
endclass
module top();
  B o, p;
  initial begin
    o = C#(byte)::new(8'd3);
    p = C#(.T(logic [3:0]), .N(5))::new(4'h2);
    $display(o.s, p.s);
  end
endmodule
