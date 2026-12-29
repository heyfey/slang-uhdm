module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  sub v();
  initial begin
    u.t(1);
    v.t(2);
  end
endmodule
