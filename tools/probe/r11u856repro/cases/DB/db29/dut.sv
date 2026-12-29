module top;
  reg c;
  integer i;
  task t;
    #1 disable t;
  endtask
  initial t;
endmodule
