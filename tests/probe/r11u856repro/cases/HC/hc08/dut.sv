module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u[1:0]();
  initial u[0].t(1);
endmodule
