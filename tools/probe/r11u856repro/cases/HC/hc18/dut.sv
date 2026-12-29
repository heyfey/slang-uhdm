module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  initial u.t(.a(1));
endmodule
