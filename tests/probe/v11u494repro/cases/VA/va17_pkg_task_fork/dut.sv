package pk;
  task automatic pt(input int x, output int o);
    int t;
    fork
      begin
        int u;
        u = x;
        t = u;
      end
    join
    begin
      static int s;
      int n;
      n = t;
      s = n;
    end
    o = t;
  endtask
  function automatic int pf(int x);
    int r;
    begin : nb
      int q;
      q = x;
      r = q;
    end
    return r;
  endfunction
endpackage
module dut(input int a, output int y);
  int z;
  initial pk::pt(a, z);
  assign y = z + pk::pf(a);
endmodule
