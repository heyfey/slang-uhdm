module top(output int o);
  function automatic int pick(int a, int b);
    if (a == 1) begin
      if (b == 2) return 12;
      return 11;
    end
    return 3;
  endfunction
  assign o = pick(1, 3);
endmodule
