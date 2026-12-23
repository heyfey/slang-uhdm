module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam int K = 5;
  localparam logic [3:0][1:0] T = {K[3:0], 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
