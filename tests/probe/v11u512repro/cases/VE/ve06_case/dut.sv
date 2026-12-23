module top(input logic clk);
  typedef enum logic [2:0] {S[4]} s_t;
  s_t st;
  always_ff @(posedge clk)
    case (st)
      S0: st <= S1;
      S1: st <= S3;
      default: st <= S0;
    endcase
endmodule
