package p2;
  function automatic int h(); return 5; endfunction
endpackage
package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x, y;
  import p::*;
  initial begin
    x = f();
  end
  import p2::*;
  initial begin
    y = h();
  end
endmodule
