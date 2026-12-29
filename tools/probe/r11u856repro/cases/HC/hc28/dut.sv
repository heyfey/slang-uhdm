package p;
  function integer w(input integer a);
    w = a;
  endfunction
endpackage

module sub;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endmodule

module top;
  import p::*;
  sub u();
  initial u.t(1);
endmodule
