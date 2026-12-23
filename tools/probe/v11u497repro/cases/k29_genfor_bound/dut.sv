module dut(output int y [3]);
  function automatic int f(int x);
    int t;
    t = 1;
    return t + x;
  endfunction
  for (genvar i = 0; i < f(2); i++) begin : G
    assign y[i] = i;
  end
endmodule
