package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  if (1) begin : g
    import p::*;
    initial begin
      x = f();
    end
  end
endmodule
