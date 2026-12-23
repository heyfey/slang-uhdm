module top();
  function integer f(input integer x);
    f = "a" + 1;
  endfunction
  localparam P = f(3);
endmodule
