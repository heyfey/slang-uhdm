module top;
  function automatic int f();
    localparam P = 8'd3 << 4;
    return P;
  endfunction
  localparam Q = f();
endmodule
