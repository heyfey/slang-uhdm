module top #(parameter N = 2);
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  for (genvar i = 0; i < N; i++) begin : g
    int r;
    initial r = f(, i);
  end
endmodule
