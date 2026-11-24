module leaf #(parameter logic [1:0][7:0] P = {8'd0, 8'd3}) (output logic [7:0] y);
  assign y = P[0] + P[1];
endmodule
module top(output logic [7:0] v);
  leaf #(.P({8'd11, 8'd12})) o (.y(v));
endmodule
