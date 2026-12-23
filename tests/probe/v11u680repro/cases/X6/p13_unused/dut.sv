module top(output logic [7:0] o);
  logic [1:0][3:0] v = '{default: 4'hE};
  assign o = 8'h0;
endmodule
