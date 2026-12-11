package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top(output int o);
  import p::*;
  function automatic int g();
    begin
      return f();
    end
  endfunction
  assign o = g();
endmodule
