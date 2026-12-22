module top(output int o);
  function automatic int pick(int k);
    logic [3:0] d;
    d = 4'b0000;
    if (k > 1) begin
      d[1] = 1'b1;
      return 7;
    end
    return 5;
  endfunction
  assign o = pick(2);
endmodule
