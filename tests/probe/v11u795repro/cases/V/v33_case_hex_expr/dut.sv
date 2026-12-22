module top(output int o);
  function automatic int pick(logic [7:0] k);
    case (k & 8'hff)
      1: return 7;
      2: return 8;
    endcase
    return 5;
  endfunction
  assign o = pick(2);
endmodule
