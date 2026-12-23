package alpha;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
package beta;
  parameter logic [1:0][15:0] LUT = {16'h1234, 16'h5678};
endpackage
module top(output logic [7:0] q, output logic [15:0] r);
  assign q = alpha::LUT[3];
  assign r = beta::LUT[1];
endmodule
