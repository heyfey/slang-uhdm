module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    fork
      begin
        int p;
        p = x;
        o = p;
      end
    join_any
    fork : nf
      int fd;
      begin
        int q;
        q = x;
        o = q;
      end
    join_none
    fork
      fork
        begin
          int r;
          r = x;
          o = r;
        end
      join
    join
    wait fork;
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
