module top(input logic c, input int a, output int o);
  function int f(input logic c, input int a);
    f = 0;
    if (c) begin
      automatic int w;
      int u;
      w = a;
      u = w;
      f = u;
    end
  endfunction
  assign o = f(c, a);
endmodule
