module leaf #(parameter logic [2:0][10:0] P = '0) (output logic [32:0] o);
  assign o = P;
endmodule
module top (output logic [32:0] o);
  localparam logic [2:0][10:0] T = {11'h7ff, 11'h001, 11'h400};
  leaf #(.P(T)) u (.o(o));
endmodule
