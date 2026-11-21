module dut(output int y);
  function automatic int f(int x);
    int t, k;
    k = 1;
    k++;
    if (k == 2) t = 4;
    else t = 5;
    return t;
  endfunction
  assign y = f(3);
endmodule
