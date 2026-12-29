module sub;
  task t;
    $display("t");
  endtask
endmodule

module top;
  sub u();
  initial u.t();
endmodule
