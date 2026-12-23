package q;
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
endpackage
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
  function automatic int g(int x, cfg_t c);
    int v;
    v = x;
    if (x >= 2) begin
      return f(x - 1) + 1;
    end
    return 1;
  endfunction
endpackage
module top (input logic [p::g(5, p::DEF)-1:0] i, output logic [p::g(5, p::DEF)-1:0] o);
  assign o = i;
endmodule
