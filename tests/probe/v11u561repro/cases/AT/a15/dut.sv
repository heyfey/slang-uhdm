// untyped new controls of the same shapes
class B; int s = 2; function new(int a = 1, int b = 2); s = a + b; endfunction endclass
module top();
  function automatic int f(int x); return x + 1; endfunction
  B o, p, q, r;
  initial begin
    o = new(f(2), 3);
    p = new(1, );
    q = new(.b(4));
    r = new;
  end
endmodule
