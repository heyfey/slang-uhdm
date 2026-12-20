package p;
  typedef struct packed {
    shortint a;
    shortint m;
  } cfg_t;
  localparam cfg_t DEF = '{a: 3, m: 256};
  localparam int K = 9;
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
    if (x >= 2) begin
      return f(x - 1) + 1;
    end
    else begin
      return 1;
    end
  endfunction
endpackage
module top;
  logic [31:0] w;
  assign w = p::g(5);
endmodule
