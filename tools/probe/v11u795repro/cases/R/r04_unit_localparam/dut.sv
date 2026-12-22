function automatic int pick(int k);
  if (k > 1) return 7;
  return 5;
endfunction
localparam int LU = pick(2);
module top(output int o);
  assign o = LU;
endmodule
