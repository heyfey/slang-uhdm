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
    int x;
    x = c.m;
    for (int i = 0; i < 1; i++) begin
      x = f(x - 1);
    end
    return x;
  endfunction
endpackage
module top;
  localparam int W = p::g(p::DEF);
endmodule
