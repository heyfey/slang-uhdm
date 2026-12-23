module top();
  function integer f(input integer x);
    f = "a";
  endfunction
  localparam P = f(3);
endmodule
