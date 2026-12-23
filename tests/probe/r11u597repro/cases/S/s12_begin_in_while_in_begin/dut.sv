module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    begin
      while (r > 0) begin
        begin
          int t;
          t = r - 1;
          r = t;
        end
      end
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
