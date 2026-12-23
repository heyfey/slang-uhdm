module dut (input logic [7:0] a_i, output logic [3:0] o [2]);
  localparam int K = 1;
  logic [3:0] m [1];
  assign m = '{a_i[K*4 +: 4]};
  assign o[0] = m[0];
  assign o[1] = m[0];
endmodule
