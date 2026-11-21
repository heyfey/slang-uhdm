module top(output logic [7:0] o);
  localparam logic [7:0] P = (8'd1 ~^ 8'd2) ^ 8'd3;
  assign o = P;
endmodule
