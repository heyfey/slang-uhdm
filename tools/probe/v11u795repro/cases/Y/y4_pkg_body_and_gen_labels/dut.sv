package pk;
  function automatic int pick(int k);
    case (k)
      0: return 5;
      1, 2: return 6;
    endcase
    return 9;
  endfunction
endpackage
module top(output int o, output int p);
  import pk::*;
  assign o = pick(2);
  if (1) begin : g
    assign p = pick(1);
  end
endmodule
