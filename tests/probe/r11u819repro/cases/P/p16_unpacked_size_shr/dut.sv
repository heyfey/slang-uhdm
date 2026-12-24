module top (output logic o);
  logic [7:0] u [4'd4 >> 1];
  assign o = u[0][0];
endmodule
