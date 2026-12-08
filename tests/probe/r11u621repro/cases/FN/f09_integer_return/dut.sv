module top();
  function integer f(input integer x); return x * 7; endfunction
  localparam P = f(1);
endmodule
