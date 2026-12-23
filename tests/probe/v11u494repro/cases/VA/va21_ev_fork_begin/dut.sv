module dut(input int a, output int y);
  event e;
  int z;
  task automatic tk(input int x, output int o);
    @(e) fork
      int fd;
      begin
        @(e) begin
          int p;
          p = x;
          o = p;
        end
      end
    join_none
    begin
      @(e);
      begin
        int q;
        q = x;
        o = q;
      end
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
