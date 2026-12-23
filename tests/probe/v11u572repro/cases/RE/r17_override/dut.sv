// v11u572 § realParamReuseKeepsSize572: attack case
module child #(parameter real R = 1.5) (output logic [31:0] o);
  assign o = R;
endmodule
module dut (output logic [31:0] o);
  child #(.R(2.5)) u (.o(o));
endmodule
