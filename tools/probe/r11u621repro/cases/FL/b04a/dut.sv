module top();
  function bit [7:0] f(input integer x);
    f = -x;
  endfunction
  localparam P = f(3);
endmodule
