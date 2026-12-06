module top(output int o);
  task automatic t(output int k);
    reg [3:0] la [1:-1];
    la[0] = 1;
    k = la[0];
  endtask
  initial t(o);
endmodule
