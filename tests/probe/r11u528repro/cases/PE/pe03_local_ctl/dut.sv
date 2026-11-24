module top(output logic [7:0] a);
  localparam logic [3:0][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
  assign a = T[1];
endmodule
