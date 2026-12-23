package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  import p::*;
  int x;
  import p::*;
  initial begin
    x = f();
  end
endmodule
