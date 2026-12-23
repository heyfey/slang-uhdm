package pk;
  function automatic int pick(int k);
    return 6;
  endfunction
endpackage
module top(output int o, output int p);
  import pk::*;
  assign o = pick(2);
  if (1) begin : g
    assign p = pick(2);
  end
endmodule
