module top();
  function int f(input integer x);
    return x > 1 ? 4 : 5;
  endfunction
  localparam P = f(3);
endmodule
