module leaf #(parameter int P[2] = '{0, 3}) (output logic [31:0] y);
  assign y = P[1];
endmodule
module top(output logic [31:0] v);
  localparam int L[2] = '{4, 5};
  leaf #(.P(L)) o (.y(v));
endmodule
