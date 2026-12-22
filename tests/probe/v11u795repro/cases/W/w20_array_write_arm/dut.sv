module top(output int o);
  function automatic int pick(int k);
    int a [2];
    int r;
    r = 6;
    if (k > 1) begin
      a[0] = 1;
      r = 4;
    end
    return r;
  endfunction
  assign o = pick(2);
endmodule
