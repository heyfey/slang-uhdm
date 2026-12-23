module dut(input int a, output int y);
  if (1) begin : g
    function automatic int f(int x);
      int r;
      r = x;
      while (r > 0) begin
        int t;
        t = r - 1;
        r = t;
      end
      return r;
    endfunction
    assign y = f(a);
  end
endmodule
