module c #(parameter W = 3) ();
  function integer f2(input integer x);
    return -(x | 1);
  endfunction
  localparam P = f2(W);
endmodule
module top();
  c u();
endmodule
