module top();
  function int unsigned f(input integer x);
    f = -(x | 1);
  endfunction
  localparam P = f(3);
endmodule
