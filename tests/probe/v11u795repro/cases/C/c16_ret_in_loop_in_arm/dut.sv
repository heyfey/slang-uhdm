module top(output int o);
  function automatic int pick(int k);
    if (k > 1) begin
      for (int i = 0; i < 4; i++) return 7;
    end
    return 6;
  endfunction
  assign o = pick(2);
endmodule
