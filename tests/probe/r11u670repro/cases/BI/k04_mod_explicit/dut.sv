package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  import p::f;
  int x;
  initial begin
    x = f();
  end
endmodule
