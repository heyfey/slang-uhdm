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
    int w;
    w = 0;
    case (f(c.m / 8))
      5: w = 1;
      default: w = 2;
    endcase
    return w;
  endfunction
endpackage
module top;
  logic [p::g(p::DEF)-1:0] v;
endmodule
