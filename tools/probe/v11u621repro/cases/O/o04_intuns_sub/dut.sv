module top();
  function int unsigned f(input integer x);
    return x - 5;
  endfunction
  localparam P = f(3);
endmodule
