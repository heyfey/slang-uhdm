module dut(input int a, output int y);
  int z;
  task tk(input int x, output int o);
    int p;
    begin
      int q;
      automatic int r;
      q = x;
      r = q;
      p = r;
    end
    fork
      begin
        int s;
        s = p;
        o = s;
      end
    join
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
