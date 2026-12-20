package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  typedef enum logic {
    A0 = 1'b0,
    A1 = 1'b1
  } e_t;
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
    int w;
    w = 0;
    w += $bits(e_t);
    w += 1;
    w += g(c);
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::k(p::DEF);
endmodule
