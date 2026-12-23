module child #(parameter bit [2:0] R = 3'b101) (output logic [2:0] o);
  assign o[0] = R[0];
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
