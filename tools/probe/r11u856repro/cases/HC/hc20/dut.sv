module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  initial begin : b
    if (1) u.t(1);
    fork
      u.t(2);
    join
  end
endmodule
