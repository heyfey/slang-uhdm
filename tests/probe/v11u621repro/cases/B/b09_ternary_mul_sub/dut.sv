module top();
  function integer f(input integer x);
    f = (x > 1) ? x * 2 : x - 1;
  endfunction
  localparam P = f(3);
endmodule
