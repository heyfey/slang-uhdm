module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam logic [4:0][1:0] T = {10'h2a5};
  leaf #(.P(T)) u (.o(o));
endmodule
