module leaf #(parameter int unsigned W = 1) (output logic [W-1:0] y_o);
  assign y_o = '0;
endmodule
module child #(parameter int unsigned I = 0) (output logic [15:0] y);
  localparam int unsigned H = 2**I;
  leaf #(.W(H)) u_leaf (.y_o(y[H-1:0]));
endmodule
module top (output logic [15:0] y);
  child #(.I(2)) u (.y(y));
endmodule
