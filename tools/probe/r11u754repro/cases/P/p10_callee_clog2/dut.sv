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
  typedef enum logic [7:0] {
    S_A = 'b001,
    S_B = 'b010
  } s_t;
  function automatic int hx(cfg_t c);
    int w;
    w = 0;
    w += $clog2(c.a);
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
    if (hx(c) > w) begin
      w = hx(c);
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
