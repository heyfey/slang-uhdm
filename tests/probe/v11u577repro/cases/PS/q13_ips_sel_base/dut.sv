module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, input logic [2:0] m [2], output logic [7:0] o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][m[1] +: 8]), .q_o(o));
endmodule
