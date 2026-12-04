// v11u572 § realParamReuseKeepsSize572: attack case
package pk;
  localparam real R = 1.25;
endpackage
module dut (output logic [31:0] o);
  assign o = pk::R;
endmodule
