module top(output int o);
  function automatic int pick(int v);
    return (v > 3) ? v - 1 : 2;
  endfunction
  localparam A = pick(5);
  localparam B = pick(1);
  assign o = A + B;
endmodule
