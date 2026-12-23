module top;
  function automatic [7:0] f(input [7:0] x); return x; endfunction
  localparam P = f(3) << 4;
endmodule
