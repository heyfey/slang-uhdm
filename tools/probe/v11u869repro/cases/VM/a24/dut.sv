package p;
  localparam int K = 5;
endpackage
module top(input int x, output int z);
  always_comb
    case (x) matches
      p::K: z = 0;
      default: z = 2;
    endcase
endmodule
