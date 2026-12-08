module top();
  function integer f(input integer x);
    return (x == 3) * 5;
  endfunction
  localparam P = f(3);
endmodule
