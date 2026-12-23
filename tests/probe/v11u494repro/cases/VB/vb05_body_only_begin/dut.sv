module dut(input int a, output int y);
  function automatic int f(int x);
    begin
      int t;
      t = x;
      f = t;
    end
  endfunction
  task automatic tk(input int x, output int o);
    fork
      int fv;
    join
    begin : only
      int u;
      u = x;
      o = u;
    end
  endtask
  int z;
  initial tk(a, z);
  assign y = f(a) + z;
endmodule
