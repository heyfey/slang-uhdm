// § patternCaseItems511 (a bare constant pattern, parented at its item)
module top(input logic [3:0] d, output int x);
  always_comb case (d) matches
    4'd1 : x = 1;
    default : x = 0;
  endcase
endmodule
