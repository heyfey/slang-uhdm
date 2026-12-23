module dut(input int a, output int y);
  function automatic int f(int x);
    begin : b1
      int p;
      p = x;
    end : b1
    begin
      int q;
      q = x;
    end
    blk: begin
      int r;
      r = x;
      begin : b2
        int s;
        s = r;
      end
    end
    return x;
  endfunction
  assign y = f(a);
endmodule
