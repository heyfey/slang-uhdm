package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
interface ifc;
  int x;
  import p::*;
  initial begin
    x = f();
  end
endinterface
module top;
  ifc u();
endmodule
