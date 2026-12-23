// $unit scoped parameterized class name, in a function
class B; int s = 2; endclass
class C #(int T = 1) extends B; function new(int v); s = v + T; endfunction endclass
module top();
  function automatic B mk(int k);
    B o;
    o = $unit::C#(2)::new(k);
    return o;
  endfunction
  B h;
  initial h = mk(1);
endmodule
