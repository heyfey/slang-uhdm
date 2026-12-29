module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  initial begin
    lh: u.t(5);
  end
endmodule
