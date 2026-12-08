package q;
  localparam W = 4;
endpackage
module top();
  function integer f(input integer x);
    integer t; t = q::W * x; f = t;
  endfunction
  localparam P = f(3);
endmodule
