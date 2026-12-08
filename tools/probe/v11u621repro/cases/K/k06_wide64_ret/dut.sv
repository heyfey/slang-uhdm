module top();
  function integer f(input integer x);
    return 64'd5000000000;
  endfunction
  localparam P = f(3);
endmodule
