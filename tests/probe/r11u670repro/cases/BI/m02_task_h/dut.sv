package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  import p::K;
  task automatic t();
    x = K;
  endtask
  initial t();
endmodule
