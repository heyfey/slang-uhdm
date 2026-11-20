module dut(input logic clk, input int a, output int y);
  event e, f;
  int z;
  task automatic tk(input int x, output int o);
    @(posedge clk) begin
      int p;
      p = x;
      o = p;
    end
    @(e or f) begin
      int q;
      q = x;
      o = q;
    end
    @(e) fork
      begin
        int r;
        r = x;
        o = r;
      end
    join
    @(posedge clk iff x) begin
      begin
        int s;
        s = x;
        o = s;
      end
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
