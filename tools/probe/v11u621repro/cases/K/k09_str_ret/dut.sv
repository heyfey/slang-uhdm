module top();
  function integer f(input integer x);
    return "a";
  endfunction
  localparam P = f(3);
endmodule
