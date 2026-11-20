module dut(input int a, output int y);
  function static int f(int x);
    automatic int ab;
    int st;
    begin
      automatic int bb;
      int cb;
      bb = x;
      cb = bb;
      ab = cb;
    end
    st = ab;
    return st;
  endfunction
  function automatic int g(int x);
    begin
      static int sb;
      int nb;
      nb = x;
      sb = nb;
    end
    return x;
  endfunction
  assign y = f(a) + g(a);
endmodule
