module dut(input int a, output int y);
  int z;
  task automatic tk(input int x, output int o);
    if (x) begin
      int p;
      p = x;
      o = p;
    end else begin
      int q;
      q = x;
      o = q;
    end
    unique case (x)
      0: begin
        int r;
        r = x;
        o = r;
      end
      default: begin
        int s;
        s = x;
        o = s;
      end
    endcase
    case (x) inside
      [1:3]: begin
        int t;
        t = x;
        o = t;
      end
      default: ;
    endcase
    wait (x) begin
      int u;
      u = x;
      o = u;
    end
    repeat (2) begin
      int v;
      v = x;
      o = v;
    end
    while (o < 0) begin
      int w;
      w = x;
      o = w;
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
