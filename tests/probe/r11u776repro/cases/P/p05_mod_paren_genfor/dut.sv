module top(input int a, output int z [3]);
  function automatic int f(int x, int y = 2); return x * y; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign z[i] = (f(a)) + 1;
  end
endmodule
