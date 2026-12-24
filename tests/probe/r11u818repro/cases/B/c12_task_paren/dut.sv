module top;
  int vals[4];
  task automatic t(input int a);
    int vals[$];
    foreach (vals[i]) vals[i] = a;
  endtask
  initial t(1);
endmodule
