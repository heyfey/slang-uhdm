module top(output int o);
  function automatic int pick(int k);
    case (k)
      default: return 9;
      1: return 5;
    endcase
  endfunction
  assign o = pick(1);
endmodule
