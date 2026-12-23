package p;
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(3);
endpackage
module top();
  localparam Q = p::P;
endmodule
