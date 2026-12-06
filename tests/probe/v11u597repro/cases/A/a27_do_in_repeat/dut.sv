module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    repeat (2) do begin
      int t;
      t = r - 1;
      r = t;
    end while (r > 3);
    return r;
  endfunction
  assign y = f(a);
endmodule
