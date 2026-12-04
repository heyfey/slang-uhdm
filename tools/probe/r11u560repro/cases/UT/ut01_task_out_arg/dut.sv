// a $unit task passing its output formal to another $unit task
task automatic inner(output int o);
  o = 2;
endtask
task automatic outer(output int o);
  inner(o);
endtask
module top; endmodule
