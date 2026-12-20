package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  function automatic int g(cfg_t c);
    int w;
    w = 0;
    if (c.m > w) begin
      w = c.m;
    end
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::g(p::DEF);
endmodule
