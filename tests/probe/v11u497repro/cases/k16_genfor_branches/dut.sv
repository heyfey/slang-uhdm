module dut(output int y [2]);
  function automatic int f(int x);
    int t;
    if (x > 0) t = 1;
    else t = 2;
    return t;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : G
    assign y[g] = f(g);
  end
endmodule
