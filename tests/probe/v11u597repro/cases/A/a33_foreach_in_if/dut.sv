module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    int arr[2];
    r = x;
    if (r > 0) foreach (arr[i]) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
