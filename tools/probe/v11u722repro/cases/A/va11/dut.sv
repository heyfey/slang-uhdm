module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [3:0][1:0] T = {(W/2){2'b10}};
  leaf #(.P(T)) u (.o(o));
endmodule
