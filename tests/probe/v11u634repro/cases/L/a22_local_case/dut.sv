module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      logic [1:0] tv;
      tv = {din[gi], 1'b0};
      case (tv)
        2'b10: q[gi] = 1'b1;
        default: q[gi] = 1'b0;
      endcase
    end
  end
endmodule
