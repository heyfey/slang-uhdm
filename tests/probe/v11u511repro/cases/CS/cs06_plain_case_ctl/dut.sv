module top;
  logic [1:0] s; logic [7:0] y;
  always_comb
    case (s)
      2'd0: y = 8'd1;
      default: y = 8'd0;
    endcase
endmodule
