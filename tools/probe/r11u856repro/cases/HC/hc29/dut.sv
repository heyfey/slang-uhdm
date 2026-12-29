function integer u(input integer a);
  u = a;
endfunction

module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  sub u();
  initial u.t(1);
endmodule
