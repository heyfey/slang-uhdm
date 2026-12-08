module top();
  function longint f(input integer x);
    return -(x | 1);
  endfunction
  localparam P = f(3);
endmodule
