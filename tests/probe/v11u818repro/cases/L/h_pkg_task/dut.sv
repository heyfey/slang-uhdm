package pk;
  task automatic t(output int s);
    int data [4];
    int k;
    s = 0;
    foreach (data[k]) s = s + k;
  endtask
endpackage
module top;
  int r;
  initial pk::t(r);
endmodule
