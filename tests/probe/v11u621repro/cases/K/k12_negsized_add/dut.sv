module top();
  function integer f(input integer x);
    f = -8'd1 + 1;
  endfunction
  localparam P = f(3);
endmodule
