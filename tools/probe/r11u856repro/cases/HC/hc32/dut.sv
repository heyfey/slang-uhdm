module leaf;
  task t(input integer a);
    $display("leaf t %0d", a);
  endtask
endmodule

module sub;
  leaf v[1:0]();
endmodule

module top;
  sub u();
  initial u.v[0].t(1);
endmodule
