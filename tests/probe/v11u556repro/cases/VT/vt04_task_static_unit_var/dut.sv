int cnt = 0;
task bump(); cnt++; endtask
module top(output int o);
  initial bump();
  assign o = cnt;
endmodule
