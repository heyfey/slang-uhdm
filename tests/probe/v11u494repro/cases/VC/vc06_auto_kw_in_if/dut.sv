module dut(input int a, output int y);
  function automatic int f(int x);
    if (x) begin
      automatic int p;
      static int q;
      int r;
      p = x;
      q = p;
      r = q;
    end
    return x;
  endfunction
  assign y = f(a);
endmodule
