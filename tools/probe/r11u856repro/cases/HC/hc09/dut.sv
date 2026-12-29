module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  task w;
    u.t(1);
  endtask
  initial w;
endmodule
