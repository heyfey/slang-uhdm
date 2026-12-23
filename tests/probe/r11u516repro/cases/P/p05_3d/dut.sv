module top(output logic [7:0] o1, output logic [15:0] o2);
  localparam logic [1:0][1:0][7:0] T = {8'd1, 8'd2, 8'd3, 8'd4};
  assign o1 = T[1][0];
  assign o2 = T[0];
endmodule
