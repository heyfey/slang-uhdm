module top();
  function integer f(input integer x);
    return -'d1;
  endfunction
  localparam P = f(3);
endmodule
