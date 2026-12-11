module top (input logic [1:0] a, output logic q);
  generate
    always_comb
      case (a)
        2'd0: q = 1'b1;
        default: q = 1'b0;
      endcase
  endgenerate
endmodule
