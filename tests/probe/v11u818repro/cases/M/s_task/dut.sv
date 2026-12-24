module top;
  int vals [4];
  task automatic t(output int s);
    int vals [3];
    s = 0;
    foreach (vals[i]) s = s + vals[i];
  endtask
  int r;
  initial t(r);
endmodule
