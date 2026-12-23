module top();
  function integer f(input integer x);
    f = 1'b1 + 1;
  endfunction
  localparam P = f(3);
endmodule
