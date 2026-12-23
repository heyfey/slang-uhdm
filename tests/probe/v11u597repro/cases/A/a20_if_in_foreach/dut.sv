module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    int arr[2];
    r = x;
    foreach (arr[i]) if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
