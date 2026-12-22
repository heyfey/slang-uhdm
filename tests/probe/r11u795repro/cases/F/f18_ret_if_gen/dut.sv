module top(output int o [3]);
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k] = f(2);
  end
endmodule
