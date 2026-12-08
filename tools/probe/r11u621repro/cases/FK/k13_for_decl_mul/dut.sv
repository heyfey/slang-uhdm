module top();
  function integer f(input integer x);
    int s; s = 0; for (int i = 0; i < 2; i++) s = s * i; f = s + 1;
  endfunction
  localparam P = f(3);
endmodule
