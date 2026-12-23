package pk;
  function automatic int f(int x);
    static int sa [2];
    int ua [3];
    int qq [$];
    begin
      static int sb [2];
      int ub [2];
      ub[0] = x;
      sb[0] = ub[0];
    end
    ua[0] = x;
    sa[0] = ua[0];
    qq.push_back(sa[0]);
    return qq[0];
  endfunction
  function static int g(int x);
    automatic int aa [2];
    int na [2];
    begin
      automatic int ab [2];
      ab[0] = x;
      aa[0] = ab[0];
    end
    na[0] = aa[0];
    return na[0];
  endfunction
endpackage
module dut(input int a, output int y);
  assign y = pk::f(a) + pk::g(a);
endmodule
