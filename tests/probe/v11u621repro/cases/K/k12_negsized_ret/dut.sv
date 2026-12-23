module top();
  function integer f(input integer x);
    return -8'd1;
  endfunction
  localparam P = f(3);
endmodule
