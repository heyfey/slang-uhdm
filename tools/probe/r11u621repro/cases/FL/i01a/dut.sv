module top();
  function int f(input integer x);
    f = {x[3:0], x[3:0]};
  endfunction
  localparam P = f(3);
endmodule
