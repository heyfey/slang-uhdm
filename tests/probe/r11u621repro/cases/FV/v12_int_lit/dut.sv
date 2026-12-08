module top();
  function integer f(input integer x);
    int t; t = 5; f = t;
  endfunction
  localparam P = f(3);
endmodule
