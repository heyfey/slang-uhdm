package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  function automatic int f(bit [31:0] n);
    int result;
    result = 0;
    for (int i = 31; i >= 0; --i) begin
      if (n[i]) begin
        result = i;
        break;
      end
    end
    return result;
  endfunction
  function automatic int g(cfg_t c);
    if (c.m >= 16) begin
      return f(c.m / 8);
    end
    else begin
      return 1;
    end
  endfunction
  function automatic int h0(cfg_t c);
    int w;
    w = 0;
    w += c.a;
    w += c.a / 8;
    return w;
  endfunction
  function automatic int h(cfg_t c);
    int w;
    w = 0;
    w += c.a;
    w += g(c);
    return w;
  endfunction
  function automatic int h2(cfg_t c);
    int w;
    w = 0;
    if (h0(c) > w) begin
      w = h0(c);
    end
    if (h(c) > w) begin
      w = h(c);
    end
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::h2(p::DEF);
endmodule
