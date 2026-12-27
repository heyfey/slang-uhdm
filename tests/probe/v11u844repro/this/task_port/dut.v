module top(input a, output reg o);
  task t;
    input this;
    o = this;
  endtask
  always @* t(a);
endmodule
