module dut(input int a, output int y);
  function automatic int f(int x);
    int arr [2];
    int u;
    arr[0] = 1;
    u = 5;
    return arr[0] + u;
  endfunction
  assign y = f(a);
endmodule
