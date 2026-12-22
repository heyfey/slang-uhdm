module top(output int o);
  function automatic int pick(int k);
    priority case (k)
      1: return 7;
      2: return 8;
    endcase
    return 5;
  endfunction
  assign o = pick(2);
endmodule
