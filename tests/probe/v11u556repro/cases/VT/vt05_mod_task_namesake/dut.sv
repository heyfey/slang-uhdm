task t(); $display("unit"); endtask
module top;
  task t(); $display("mod"); endtask
  initial t();
endmodule
