module top;
  reg c;
  integer i;
  task t;
    begin : b
      for (i = 0; i < 2; i = i + 1) disable b;
    end
  endtask
  initial t;
endmodule
