module top(output int o);
  function automatic int pick(int k);
    case (k)
      'h1: return 7;
      'h2: return 8;
    endcase
    return 5;
  endfunction
  assign o = pick(2);
endmodule
