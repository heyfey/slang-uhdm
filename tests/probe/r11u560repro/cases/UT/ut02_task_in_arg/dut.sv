// a $unit task passing its input formal to another $unit task
task automatic inner(input int i);
  $display(i);
endtask
task automatic outer(input int i);
  inner(i);
endtask
module top; endmodule
