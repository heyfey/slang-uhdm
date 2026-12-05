// Module scope, a constant index.
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(output logic [7:0] o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[1][7:0]), .q_o(o));
endmodule
