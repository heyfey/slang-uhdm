module top(input logic a);
  task automatic t(input logic x);
    $display(x);
  endtask
  initial t(a);
endmodule
