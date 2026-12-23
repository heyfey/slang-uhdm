module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    int top_l;
    top_l = a;
    if (c) begin int if_l; if_l = top_l; top_l = if_l + 1; end
    return top_l;
  endfunction
  assign o = f(c, a);
endmodule
