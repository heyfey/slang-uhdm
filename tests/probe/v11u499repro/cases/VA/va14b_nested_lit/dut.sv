module leaf #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module mid #(parameter P = 2) (output logic [15:0] o);
  leaf #(.P(5'd9)) l(o);
endmodule
module top (output logic [15:0] o);
  mid #(.P(6'h3)) m(o);
endmodule
