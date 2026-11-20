module dut(input int a, output int y);
  function automatic int f(int x);
    automatic int aa [2];
    automatic int aq [$];
    static int sa [2];
    int na [2];
    aa[0] = x;
    aq.push_back(aa[0]);
    sa[0] = aq[0];
    na[0] = sa[0];
    return na[0];
  endfunction
  function int g(int x);
    automatic int ga [3];
    automatic byte gd [];
    int gn [2];
    ga[0] = x;
    gn[0] = ga[0];
    return gn[0];
  endfunction
  task tk(input int x, output int o);
    automatic int ta [2];
    ta[1] = x;
    o = ta[1];
  endtask
  int z;
  initial tk(a, z);
  assign y = f(a) + g(a) + z;
endmodule
