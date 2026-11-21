module dut(output int y);
  function automatic int f(int x);
    int t;
    if (x - 5) t = 1;
    else t = 2;
    return t;
  endfunction
  assign y = f(3);
endmodule
