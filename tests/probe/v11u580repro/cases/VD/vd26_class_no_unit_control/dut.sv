// § unitPortDimBind580 — control outside the law
class C;
  function int f(input int v [2]);
    return v[0];
  endfunction
endclass
module top(output int b);
  initial begin
    C c = new;
    int a [2];
    a[0] = 1; a[1] = 2;
    b = c.f(a);
  end
endmodule
