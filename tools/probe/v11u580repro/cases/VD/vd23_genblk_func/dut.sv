// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
module top(output int b);
  if (1) begin : g
    function automatic int f(input int v [N]);
      return v[0];
    endfunction
    int a [N];
    assign a[0] = 1;
    assign a[1] = 2;
    assign b = f(a);
  end
endmodule
