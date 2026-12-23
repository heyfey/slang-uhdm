module top();
  function integer f(input integer x);
    f = x * 2; if (x > 1) return 1;
  endfunction
  localparam P = f(3);
endmodule
