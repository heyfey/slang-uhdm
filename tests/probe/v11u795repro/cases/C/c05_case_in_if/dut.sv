module top(output int o);
  function automatic int pick(int k);
    if (k > 0) begin
      case (k)
        1: return 21;
        2: return 22;
      endcase
    end
    return 20;
  endfunction
  assign o = pick(2);
endmodule
