module top();
  function integer f(input integer x);
    return +x;
  endfunction
  localparam P = f(3);
endmodule
