module top();
  function automatic integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  localparam P = f(3);
endmodule
