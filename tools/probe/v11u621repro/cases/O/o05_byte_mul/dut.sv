module top();
  function byte f(input integer x);
    f = x * 100;
  endfunction
  localparam P = f(3);
endmodule
