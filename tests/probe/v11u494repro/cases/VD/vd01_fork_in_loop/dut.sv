module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    for (int i = 0; i < 2; i++) begin
      fork
        int k;
        automatic int j = i;
        begin
          k = j;
          o = k;
        end
      join_none
    end
    fork
      int m;
      begin
        m = x;
        o = m;
      end
    join_none
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
