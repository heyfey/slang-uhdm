module top();
  function bit [7:0] f(input integer x);
    return x > 1 ? 4 : 5;
  endfunction
  localparam P = f(3);
endmodule
