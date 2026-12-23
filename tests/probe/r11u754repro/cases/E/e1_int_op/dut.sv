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
  function automatic int g(int x);
    if (x >= 16) begin
      return f(x / 8);
    end
    else begin
      return 1;
    end
  endfunction
endpackage
module top;
  typedef logic [p::g(256)-1:0] t;
  t v;
endmodule
