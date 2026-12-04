// § realParamReuseKeepsSize572: in an instantiated child
module child (output logic [31:0] o);
  localparam real R = 1.05;
  assign o = R;
endmodule
module dut (output logic [31:0] o);
  child u (.o(o));
endmodule
