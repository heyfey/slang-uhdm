module top #(parameter int p = $size(logic [5:0])) (output logic [31:0] o);
  assign o = p;
endmodule
