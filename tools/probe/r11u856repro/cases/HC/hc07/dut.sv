module leaf;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module sub;
  leaf v();
endmodule

module top;
  sub u();
  initial u.v.t(1);
endmodule
