module leaf #(parameter logic [7:0] P[0:1] = '{8'd1, 8'd2}) (output logic [7:0] y);
  assign y = P[0] ^ P[1];
endmodule
module top(output logic [7:0] v);
  leaf #(.P('{8'd9, 8'd10})) o (.y(v));
endmodule
