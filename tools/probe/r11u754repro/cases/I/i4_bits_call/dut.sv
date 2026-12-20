package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  typedef enum logic [7:0] {
    E0 = 'b000_00000,
    E1 = 'b001_00000
  } e_t;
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
  function automatic int h(cfg_t c);
    if (c.a >= 2) begin
      return f(c.a);
    end
    else begin
      return 1;
    end
  endfunction
  function automatic int k(cfg_t c);
    int x;
    x = 0;
    x += $bits(e_t);
    x += h(c);
    return x;
  endfunction
  function automatic int g(cfg_t c);
    int w;
    w = 0;
    w += k(c);
    if (c.m >= 16) begin
      w += f(c.m / 8);
    end
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::g(p::DEF);
endmodule
