module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [3:0][15:0] arr, input logic [1:0] k, output logic [7:0] o);
  sub u (.d_i(arr[k][7:0]), .q_o(o));
endmodule
