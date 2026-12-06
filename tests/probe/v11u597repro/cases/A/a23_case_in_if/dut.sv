module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) case (r)
      1: begin
      int t;
      t = r - 1;
      r = t;
      end
      default: r = 0;
    endcase
    return r;
  endfunction
  assign y = f(a);
endmodule
