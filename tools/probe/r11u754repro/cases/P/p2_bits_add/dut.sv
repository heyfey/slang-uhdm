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
  typedef enum logic [1:0] {
    S_A,
    S_B
  } s_t;
  function automatic int h(cfg_t c);
    int w;
    w = 0;
    w += $bits(s_t);
    w += g(c);
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::h(p::DEF);
endmodule
