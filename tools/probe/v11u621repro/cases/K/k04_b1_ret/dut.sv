module top();
  function integer f(input integer x);
    return 1'b1;
  endfunction
  localparam P = f(3);
endmodule
