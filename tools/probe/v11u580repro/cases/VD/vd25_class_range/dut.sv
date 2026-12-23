// § unitPortDimBind580 — class method argument: golden leaves the $unit dimension ref of the class definition dangling (the fix R11V580_UNITDIMCLASS_OFF); another object differs
parameter int N = 2;
class C;
  function int f(input int v [0:N-1]);
    return v[0];
  endfunction
endclass
module top(output int b);
  initial begin
    C c = new;
    int a [N];
    a[0] = 1; a[1] = 2;
    b = c.f(a);
  end
endmodule
