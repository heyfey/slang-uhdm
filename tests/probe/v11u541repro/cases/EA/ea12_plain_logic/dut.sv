module dut (input logic [7:0] x, output logic [7:0] o);
  logic [1:0][1:0] v [2];
  assign v[0] = x[3:0];
  assign v[1] = x[7:4];
  assign o = {v[1], v[0]};
endmodule
