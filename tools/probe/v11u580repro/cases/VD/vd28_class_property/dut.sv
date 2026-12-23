// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
class C;
  int q [N];
endclass
module top(output int b);
  initial begin
    C c = new;
    c.q[0] = 1;
    b = c.q[0];
  end
endmodule
