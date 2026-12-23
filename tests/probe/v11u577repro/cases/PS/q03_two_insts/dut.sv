module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, output logic [7:0] o, p);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][7:0]), .q_o(o));
  sub v (.d_i(arr[k][15:8]), .q_o(p));
endmodule
