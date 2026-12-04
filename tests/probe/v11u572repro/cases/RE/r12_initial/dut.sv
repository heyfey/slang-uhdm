// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  localparam real R = 1.5;
  logic [31:0] v;
  initial v = R;
  assign o = v;
endmodule
