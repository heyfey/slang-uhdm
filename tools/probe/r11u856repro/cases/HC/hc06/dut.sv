module top;
  if (1) begin : g
    task t(input integer a);
      $display("t %0d", a);
    endtask
  end
  initial g.t(1);
endmodule
