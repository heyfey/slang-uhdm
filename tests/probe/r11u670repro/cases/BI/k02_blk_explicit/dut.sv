package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  initial begin
    import p::f;
    x = f();
  end
endmodule
