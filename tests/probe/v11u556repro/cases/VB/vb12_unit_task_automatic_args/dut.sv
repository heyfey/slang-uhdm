task automatic ut(input int a, ref int r);
  r = a * 2;
endtask
module top(output int o);
  int r;
  initial begin ut(3, r); o = r; end
endmodule
