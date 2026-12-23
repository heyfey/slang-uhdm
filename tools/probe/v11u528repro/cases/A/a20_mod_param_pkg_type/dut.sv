package cfg_pkg;
  typedef logic [3:0][7:0] lut_t;
endpackage
module top #(parameter cfg_pkg::lut_t LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4}) (output logic [7:0] q);
  assign q = LUT[2];
endmodule
