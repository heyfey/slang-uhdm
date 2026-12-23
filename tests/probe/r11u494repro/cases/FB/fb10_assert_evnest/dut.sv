module dut(input int a, output int y);
  event e1, e2;
  int z;
  task automatic tk(input int x, output int o);
    assert (x > 0) begin
      int t;
      t = x;
      o = t;
    end else begin
      int u;
      u = 0;
      o = u;
    end
    @(e1) @(e2) begin
      int w;
      w = 1;
      o = w;
    end
    if (x) @(e1) begin
      int v;
      v = 2;
      o = v;
    end
    begin
      static int s;
      s = 1;
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
