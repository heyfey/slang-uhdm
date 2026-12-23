module leaf #(parameter int D[1:0] = '{5, 7}) (output logic [31:0] y);
  assign y = D[1];
endmodule
module top(output logic [31:0] v);
  leaf #(.D('{21, 22})) o (.y(v));
endmodule
