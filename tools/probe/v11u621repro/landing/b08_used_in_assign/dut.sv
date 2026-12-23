module top();
  function integer g(input integer x); int t; t = x - 9; g = t * 2; endfunction localparam P = g(3); integer v; assign v = P;
endmodule
