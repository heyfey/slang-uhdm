module top(output int a [3]);
  time t;
  for (genvar g = 0; g < 3; g++) begin : gb
    assign a[g] = $bits(t) + g;
  end
endmodule
