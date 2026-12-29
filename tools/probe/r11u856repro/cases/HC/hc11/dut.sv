module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top(input clk);
  sub u();
  always @(posedge clk) u.t(1);
endmodule
