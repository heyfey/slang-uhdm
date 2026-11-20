module dut(input int a, output int y);
  task automatic tk(input int x, output int o);
    fork
      begin
        int t;
        t = x;
        o = t;
      end
    join
    case (x)
      0: begin
        int u;
        u = 1;
        o = u;
      end
      default: o = 0;
    endcase
  endtask
  int z;
  initial tk(a, z);
  assign y = z;
endmodule
