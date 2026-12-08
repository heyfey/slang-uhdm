module top();
  function int f(input integer x);
    return x == 3;
  endfunction
  localparam P = f(3);
endmodule
