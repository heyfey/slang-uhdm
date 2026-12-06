module top(input int i, output int y [2]);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  for (genvar k = 0; k < 2; k++) begin : gl
    assign y[k] = g(i);
  end
endmodule
