module top();
  function shortint f(input integer x);
    integer t; t = x * 20000; f = t;
  endfunction
  localparam P = f(3);
endmodule
