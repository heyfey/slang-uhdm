module top();
  function logic [7:0] f(input integer x);
    f = x + 1; return x == 3;
  endfunction
  localparam P = f(3);
endmodule
