module dut (input int x, output int y);
  function automatic int mix(int a, int b = 2, int c = 5);
    return a + b + c;
  endfunction
  assign y = mix(x, 1);
endmodule
