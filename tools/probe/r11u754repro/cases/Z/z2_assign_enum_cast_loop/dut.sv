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
  typedef enum logic [1:0] {EA, EB, EC} e_t;
  function automatic int ew(e_t e);
    case (e)
      EA: return 1;
      EB: return 2;
      default: return 3;
    endcase
  endfunction
  function automatic int h(cfg_t c);
    int x;
    int w;
    x = c.a;
    w = 0;
    for (int i = 0; i < 2; i++)
      w += ew(e_t'(i));
    return w;
  endfunction
endpackage
module top;
  localparam int W = p::h(p::DEF);
endmodule
