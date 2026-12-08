module top();
  function integer f(input integer x);
    return x inside {3, 4};
  endfunction
  localparam P = f(3);
endmodule
