module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  if (1) begin : g
    assign z = (f(a));
  end
endmodule
