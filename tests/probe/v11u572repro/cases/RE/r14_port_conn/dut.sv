// v11u572 § realParamReuseKeepsSize572: attack case
module child (input logic [31:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module dut (output logic [31:0] o);
  localparam real R = 1.5;
  child u (.i(R), .o(o));
endmodule
