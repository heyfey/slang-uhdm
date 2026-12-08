module top();
  function bit [7:0] f(input integer x);
    return -x;
  endfunction
  localparam P = f(3);
endmodule
