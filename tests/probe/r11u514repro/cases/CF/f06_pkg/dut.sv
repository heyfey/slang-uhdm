package p;
function int fun(int val);
  return val + 1;
endfunction
endpackage
module top();
import p::*;
localparam a = fun(3);
endmodule
