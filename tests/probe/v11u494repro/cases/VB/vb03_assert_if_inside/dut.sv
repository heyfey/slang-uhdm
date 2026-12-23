module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    assert (x) begin
      if (x > 1) begin
        int p;
        p = x;
        o = p;
      end
      begin
        int q;
        q = x;
        o = q;
      end
    end
    begin
      assert (x) else begin
        int r;
        r = x;
        o = r;
      end
    end
    for (int i = 0; i < 2; i++)
      assert (i) begin
        int s;
        s = i;
        o = s;
      end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
