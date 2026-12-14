module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam logic [3:0][1:0] T = {-4'sd3, 4'h1};
  leaf #(.P(T)) u (.o(o));
endmodule
