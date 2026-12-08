module top();
  function logic signed [7:0] f(input integer x);
    return x != 3;
  endfunction
  localparam P = f(3);
endmodule
