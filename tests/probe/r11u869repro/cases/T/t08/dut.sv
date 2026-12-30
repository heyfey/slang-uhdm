module top(input logic [7:0] a, output logic z);
  always_comb
    case (a) inside
      [8'd100 +/- 8'd5]: z = 1'b1;
      default: z = 1'b0;
    endcase
endmodule
