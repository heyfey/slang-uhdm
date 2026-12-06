module top(input logic [1:0] s, input int a, output int o);
  typedef struct packed { logic [15:0] hi; logic [15:0] lo; } pair_t;
  function automatic void f(input logic [1:0] s, input int a, output int r);
    r = 0;
    if (s == 0) r = a;
    else if (s == 1) begin int t; t = a + 1; r = t; end
    else if (s == 2) begin pair_t p; p = a; r = p.lo; end
    else begin logic [3:0] q; q = a[3:0]; r = q; end
  endfunction
  always_comb f(s, a, o);
endmodule
