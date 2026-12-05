module dut (input logic [15:0] i, output logic [15:0] o);
  localparam logic [1:0][15:0] P = '{16'd1, 16'd2};
  assign o = P[1] | i;
endmodule
