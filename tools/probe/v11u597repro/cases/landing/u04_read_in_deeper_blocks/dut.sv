module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c) begin
      int t;
      t = a;
      begin f = t; end
      for (int i = 0; i < 2; i++) f = f + t;
      if (a > 0) begin f = f + t; end
    end
  endfunction
  assign o = f(c, a);
endmodule
