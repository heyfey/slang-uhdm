module top();
  function bit [7:0] f(input integer x);
    return x * 2;
  endfunction
  localparam P = f(3);
endmodule
