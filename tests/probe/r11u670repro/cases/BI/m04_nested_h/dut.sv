package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top;
  int x;
  import p::*;
  always_comb begin
    begin
      x = f();
    end
  end
endmodule
