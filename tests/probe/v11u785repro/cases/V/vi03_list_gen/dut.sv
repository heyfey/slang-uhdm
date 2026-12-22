// § ternArmInsideRange785v: an inside arm over plain elements, generate scope
module top #(parameter int K = 1) (output logic [31:0] y);
  if (K > 0) begin : blk
    assign y = (K == 1) ? (5 inside {1, 5, 9}) : '0;
  end
endmodule
