package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  if (1) begin : g
    initial begin
      import p::*;
      x = f();
    end
  end
endmodule
