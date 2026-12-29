module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  task t(input integer a);
    $display("top t %0d", a);
  endtask
  initial u.t(1);
endmodule
