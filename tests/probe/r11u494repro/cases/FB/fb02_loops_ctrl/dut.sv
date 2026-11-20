module dut(input int a, output int y);
  event ev;
  task automatic tk(input int x, output int o);
    int arr[4];
    o = 0;
    foreach (arr[i]) begin
      int t;
      t = i;
      o += t;
    end
    do begin
      int u;
      u = o;
      o = u - 1;
    end while (o > 0);
    @(ev) begin
      int w;
      w = 1;
      o = w;
    end
    #1 begin
      int d;
      d = 2;
      o = d;
    end
    forever begin
      int fv;
      fv = 3;
      o = fv;
      break;
    end
  endtask
  int z;
  initial tk(a, z);
  assign y = z;
endmodule
