package p;
  localparam logic [3:0][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module top import p::*; (output logic [7:0] a);
  assign a = T[1];
endmodule
