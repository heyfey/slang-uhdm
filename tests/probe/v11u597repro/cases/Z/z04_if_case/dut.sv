module dut(input int a, output int y);
  event e;
  int g;
  task automatic f(int x);
    int r;
    int arr[2];
    r = x;
    if (r > 0)
      case (r) default: begin
        int t;
        t = r - 1;
        r = t;
      end
    endcase
    g = r;
  endtask
  initial f(a);
  assign y = g;
endmodule
