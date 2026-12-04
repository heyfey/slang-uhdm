// v11u572 § realParamReuseKeepsSize572: attack case
module child (output logic [31:0] o);
  localparam real R = 1.05;
  assign o = R;
endmodule
module dut (output logic [31:0] o1, o2);
  child u1 (.o(o1));
  child u2 (.o(o2));
endmodule
