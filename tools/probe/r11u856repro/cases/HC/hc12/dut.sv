module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  if (1) begin : g
    initial u.t(1);
  end
endmodule
