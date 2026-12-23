module top();
  function integer f(input integer x);
    f = -'d1;
  endfunction
  localparam P = f(3);
endmodule
