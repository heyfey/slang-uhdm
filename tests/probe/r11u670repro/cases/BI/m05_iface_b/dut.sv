package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
interface ifc;
  int x;
  initial begin
    import p::*;
    x = f();
  end
endinterface
module top;
  ifc u();
endmodule
