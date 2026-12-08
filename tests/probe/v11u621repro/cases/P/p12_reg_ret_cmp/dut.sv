module top();
  function reg [3:0] f(input integer x);
    return x >= 3;
  endfunction
  localparam P = f(3);
endmodule
