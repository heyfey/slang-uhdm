// § condPredCompAnd511
module top(input logic a, input logic b, input logic c, output logic g);
  assign g = a &&& b &&& c ? 1'b1 : 1'b0;
endmodule
