// v11u572 § realParamReuseKeepsSize572: attack case
interface ifc (output logic [31:0] o);
  localparam real R = 1.5;
  assign o = R;
endinterface
module dut (output logic [31:0] o);
  ifc i(.o(o));
endmodule
