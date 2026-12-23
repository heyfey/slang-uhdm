module top();
  function int f(input integer x);
    f = -x;
  endfunction
  localparam P = f(3);
endmodule
