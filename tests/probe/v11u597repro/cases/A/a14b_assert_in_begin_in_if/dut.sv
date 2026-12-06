module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      assert (r != 3) begin
        int t;
        t = r - 1;
        r = t;
      end else begin
        int u;
        u = 0;
        r = u;
      end
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
