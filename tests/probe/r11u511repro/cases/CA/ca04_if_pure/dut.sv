// § condPredCompAnd511
module top(input logic a, input logic b, output logic g);
  always_comb if (a &&& b) g = 1; else g = 0;
endmodule
