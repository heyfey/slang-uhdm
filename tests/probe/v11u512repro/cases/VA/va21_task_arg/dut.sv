module top();
  int a;
  task automatic t(input int v); endtask
  initial t((a *= 3));
endmodule
