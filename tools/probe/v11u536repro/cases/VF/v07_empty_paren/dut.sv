module top(output int y);
  function automatic int f();
    localparam int A = 5;
    localparam int B = A + 1;
    return A * B;
  endfunction
  assign y = f();
endmodule
