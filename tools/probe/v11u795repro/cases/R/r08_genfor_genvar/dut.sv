module top(output int o [3]);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : gl
    assign o[i] = pick(i);
  end
endmodule
