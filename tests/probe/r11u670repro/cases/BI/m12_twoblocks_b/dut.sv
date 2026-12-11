package p2;
  function automatic int h(); return 5; endfunction
endpackage
package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x, y;
  initial begin
    import p::*;
    x = f();
  end
  initial begin
    import p2::*;
    y = h();
  end
endmodule
