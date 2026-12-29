module leaf;
  task t(input integer a);
    $display("leaf t %0d", a);
  endtask
endmodule

module sub;
  leaf v();
  task t(input integer a);
    $display("sub t %0d", a);
  endtask
endmodule

module top;
  sub u();
  initial u.v.t(1);
endmodule
