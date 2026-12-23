module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    do begin
      int d;
      d = a;
      if (c) begin int n; n = d + 1; f = n; end
      else f = d;
    end while (0);
  endfunction
  assign o = f(c, a);
endmodule
