module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    randcase
      1: begin
        int p;
        p = x;
        o = p;
      end
      2: begin
        int q;
        q = x;
        o = q;
      end
    endcase
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
