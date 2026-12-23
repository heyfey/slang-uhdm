// § unitPortDimBind580 — class method argument: golden leaves the $unit dimension ref of the class definition dangling (the fix R11V580_UNITDIMCLASS_OFF); another object differs
parameter int N = 2;
class C;
  task t(input int v [N], output int o);
    o = v[0];
  endtask
endclass
module top(output int b);
  initial begin
    C c = new;
    int a [N];
    a[0] = 1; a[1] = 2;
    c.t(a, b);
  end
endmodule
