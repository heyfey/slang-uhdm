module top(output logic [7:0] o);
  logic [7:0] u [0:1] = '{default: 8'h4};
  assign o = u[0];
endmodule
