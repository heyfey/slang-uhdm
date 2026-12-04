// control: the same two tasks inside a module
module top;
  task automatic inner(output int o);
    o = 2;
  endtask
  task automatic outer(output int o);
    inner(o);
  endtask
endmodule
