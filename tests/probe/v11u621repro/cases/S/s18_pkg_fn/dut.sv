package p;
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
endpackage
module top();
  localparam P = p::f(3);
endmodule
