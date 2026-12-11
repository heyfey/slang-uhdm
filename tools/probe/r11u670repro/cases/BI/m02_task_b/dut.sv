package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  task automatic t();
    import p::K;
    x = K;
  endtask
  initial t();
endmodule
