// Three dimensions, the part select last.
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, input logic j, output logic [7:0] o);
  logic [15:0] arr [4][2];
  sub u (.d_i(arr[k][j][7:0]), .q_o(o));
endmodule
