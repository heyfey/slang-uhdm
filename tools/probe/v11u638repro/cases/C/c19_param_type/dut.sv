localparam int W = 4;
typedef logic [W-1:0] T;
module top #(parameter T [1:0] P = '0)(output logic o);
  assign o = P[0][0];
endmodule
