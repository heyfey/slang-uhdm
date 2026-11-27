// a part select range of a package parameter with a constant range and a bit of a signal index
package tbl;
  parameter logic [15:0] H = 16'hbeef;
endpackage
module dut (input logic [3:0] i, output logic o, output logic [3:0] o2);
  assign o = tbl::H[i];
  assign o2 = tbl::H[7:4];
endmodule
