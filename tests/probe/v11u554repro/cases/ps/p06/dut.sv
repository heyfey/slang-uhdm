// indexed part-select of a package parameter by a signal
package tbl;
  parameter logic [31:0] WORD = 32'hdeadbeef;
endpackage
module dut (input logic [2:0] s, output logic [3:0] o);
  assign o = tbl::WORD[s*4 +: 4];
endmodule
