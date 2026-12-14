module leaf #(parameter logic [3:0][1:0] P = '0, parameter logic [3:0][1:0] Q = '0) (output logic [7:0] o);
  assign o = P ^ Q;
endmodule
module top (output logic [7:0] o, p);
  localparam logic [3:0][1:0] T = {4'ha, 4'h5};
  leaf #(.P(T), .Q(T)) u (.o(o));
  leaf #(T, T) v (.o(p));
endmodule
