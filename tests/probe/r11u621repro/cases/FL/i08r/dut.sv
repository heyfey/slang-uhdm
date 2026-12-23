module top();
  function int f(input integer x);
    return x || 0;
  endfunction
  localparam P = f(3);
endmodule
