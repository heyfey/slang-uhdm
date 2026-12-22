// § ternArmInsideRange785v: an inside arm over plain elements folds (UINT:1)
module top #(parameter int K = 1) (output logic [31:0] y);
  assign y = (K == 1) ? (5 inside {1, 5, 9}) : '0;
endmodule
