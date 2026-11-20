module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    assert #0 (x > 0) else $error("e");
    assert (x > 1) else begin
      int q;
      q = x;
      o = q;
    end
    assume (x > 2) begin
      int r;
      r = x;
      o = r;
    end
    cover (x > 3) begin
      int s;
      s = x;
      o = s;
    end
    assert (x > 4) begin
      begin
        int n;
        n = x;
        o = n;
      end
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
