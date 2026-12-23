package p;
  function automatic int f(bit [31:0] n);
    return n;
  endfunction
  localparam int W = f(7 + 1);
endpackage
module top;
  import p::*;
  logic [W-1:0] v;
endmodule
