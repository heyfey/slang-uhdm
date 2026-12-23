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
  function automatic int h(cfg_t c);
    int w;
    w = 0;
    w += g(c);
    return w;
  endfunction
endpackage
interface ift
  import p::*;
#(
  cfg_t CFG = DEF
);
  typedef logic [h(CFG)-1:0] t;
  t v;
endinterface
module top;
  ift u();
endmodule
