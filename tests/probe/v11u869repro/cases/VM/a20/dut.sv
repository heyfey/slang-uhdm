module top(input int x, output int z);
  always_comb
    case (x) matches
      5 &&& (x > 0): z = 0;
      default: z = 2;
    endcase
endmodule
