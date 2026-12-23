package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  function automatic int h(cfg_t c);
    int w;
    w = 0;
    w += c.m;
    return w;
  endfunction
  function automatic int g(cfg_t c);
    int w;
    w = 0;
    if (h(c) > w) begin
      w = h(c);
    end
    return w;
  endfunction
  function automatic int k(cfg_t c);
    int a;
    int b;
    a = h(c);
    b = g(c);
    return (a + b - 1) / b;
  endfunction
  function automatic int top_k(cfg_t c);
    int n;
    n = 0;
    if (k(c) > n) begin
      n = k(c);
    end
    return n;
  endfunction
endpackage
module top;
  localparam int W = p::top_k(p::DEF);
endmodule
