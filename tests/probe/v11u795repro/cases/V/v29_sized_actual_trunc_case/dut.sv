module top(output int o);
  function automatic int pick(logic [1:0] k);
    case (k)
      0: return 7;
      1: return 6;
      default: return 5;
    endcase
  endfunction
  assign o = pick(4);
endmodule
