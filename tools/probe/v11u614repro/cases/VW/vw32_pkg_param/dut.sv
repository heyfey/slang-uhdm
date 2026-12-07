package p;
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  parameter int Q = f(17, 17);
endpackage
module top; int y = p::Q; endmodule
