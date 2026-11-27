// a package localparam selecting another package parameter by a package parameter index
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
  localparam int IDX = 2;
  localparam logic [7:0] PICK = LUT[IDX];
endpackage
module dut (output logic [7:0] o);
  assign o = tbl::PICK;
endmodule
