module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    int arr[2];
    r = x;
    if (r > 0) begin
      foreach (arr[i]) r = r + arr[i];
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
