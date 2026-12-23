module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    @* begin
      int p;
      p = x;
      o = p;
    end
    @(x) begin
      @(x) begin
        int q;
        q = x;
        o = q;
      end
    end
    #1 @(x) begin
      int r;
      r = x;
      o = r;
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
