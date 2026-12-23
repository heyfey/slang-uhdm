// § condPredCompAnd511
module top(input logic [1:0] sel, input logic [7:0] d, output logic g);
  assign g = sel[0] &&& d[1] ? 1'b1 : 1'b0;
endmodule
