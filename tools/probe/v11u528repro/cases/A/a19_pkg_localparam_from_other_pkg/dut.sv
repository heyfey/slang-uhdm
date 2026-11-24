package base_pkg;
  parameter logic [1:0][7:0] PAIR = {8'h5A, 8'hA5};
endpackage
package cfg_pkg;
  localparam logic [3:0][7:0] LUT = {base_pkg::PAIR, 8'hC3, 8'hD4};
endpackage
module top(output logic [7:0] q, r);
  assign q = cfg_pkg::LUT[3];
  assign r = base_pkg::PAIR[0];
endmodule
