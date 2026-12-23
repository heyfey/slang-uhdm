module dut(input int a, output int y);
  function automatic int f(int x);
    int r;
    begin : blk
      int x;
      x = 5;
      r = x;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
