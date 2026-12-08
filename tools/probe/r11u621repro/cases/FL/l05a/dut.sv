module top();
  function logic [7:0] f(input integer x);
    f = x[5:2];
  endfunction
  localparam P = f(3);
endmodule
