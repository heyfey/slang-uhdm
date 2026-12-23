package p;
  typedef struct packed { int max_data_width; } cfg_t;
  localparam cfg_t CFG = '{max_data_width: 64};
  function automatic int f(bit [31:0] n);
    int result;
    result = 0;
    for (int i = 31; i >= 0; --i) begin
      if (n[i]) begin
        result = i;
        break;
      end
    end
    if ((2**result) == n) begin
      return result;
    end
    else begin
      return result + 1;
    end
  endfunction
  function automatic int g(cfg_t c);
    if (c.max_data_width >= 16) begin
      return f(f(c.max_data_width / 8) + 1);
    end
    else begin
      return 1;
    end
  endfunction
endpackage
module top;
  import p::*;
  localparam int W = g(CFG);
  logic [W-1:0] v;
endmodule
