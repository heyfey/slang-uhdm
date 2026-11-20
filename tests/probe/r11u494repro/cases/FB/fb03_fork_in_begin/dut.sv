module dut(input int a, output int y);
  task automatic tk(input int x, output int o);
    begin
      fork : nf
        begin
          int t;
          t = x;
          o = t;
        end
      join
      fork
        int fl;
        fl = 1;
      join_none
    end
  endtask
  task st(input int x, output int o);
    begin
      int t;
      t = x;
      o = t;
    end
  endtask
  int z;
  initial begin tk(a, z); st(a, z); end
  assign y = z;
endmodule
