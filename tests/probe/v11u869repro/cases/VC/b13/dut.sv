module top(output reg z);
  task automatic t(output reg o);
    var reg rx;
    rx = 1'b1;
    o = rx;
  endtask
  initial t(z);
endmodule
