module c #(parameter P = 1) ();
endmodule
module top();
  function integer f2(input integer x);
    return -(x | 1);
  endfunction
  c #(.P(f2(3))) u();
endmodule
