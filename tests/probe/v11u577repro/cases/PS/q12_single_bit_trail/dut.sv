module sub(input logic d_i, output logic q_o);
  assign q_o = ~d_i;
endmodule
module dut(input logic [1:0] k, input logic [3:0] j, output logic o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][j]), .q_o(o));
endmodule
