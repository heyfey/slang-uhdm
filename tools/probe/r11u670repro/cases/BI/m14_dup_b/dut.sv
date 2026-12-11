package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  import p::*;
  int x;
  initial begin
    import p::*;
    x = f();
  end
endmodule
