module top(input logic c, a);
  clocking cb @(posedge c);
    input a;
  endclocking
endmodule
