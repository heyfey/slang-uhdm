package pk;
  function automatic int fa(int x);
    int t;
    t = x;
    return t;
  endfunction
  function int fs(int x);
    int t;
    t = x;
    return t;
  endfunction
  task automatic ta(output int o);
    int t;
    t = 1;
    o = t;
  endtask
endpackage
module dut(input int a, output int y);
  import pk::*;
  int z;
  initial ta(z);
  assign y = fa(a) + fs(a) + z;
endmodule
