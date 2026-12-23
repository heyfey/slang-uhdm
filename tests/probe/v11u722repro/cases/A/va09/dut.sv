module leaf #(parameter logic [4:0][12:0] P = '0) (output logic [64:0] o);
  assign o = P;
endmodule
module top (output logic [64:0] o);
  localparam logic [4:0][12:0] T = {13'h1fff, 13'h0001, 13'h1000, 13'h0aaa, 13'h1555};
  leaf #(.P(T)) u (.o(o));
endmodule
