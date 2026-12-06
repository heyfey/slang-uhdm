module top(input int i, output int y [4]);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  for (genvar k = 0; k < g(1); k++) begin : gl
    assign y[k] = i;
  end
endmodule
