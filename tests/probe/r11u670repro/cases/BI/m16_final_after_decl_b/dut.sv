package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  initial begin
    int y;
    import p::K;
    y = K;
    x = y;
  end
endmodule
