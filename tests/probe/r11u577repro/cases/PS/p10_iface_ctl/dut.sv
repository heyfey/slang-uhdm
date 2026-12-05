// Control: a whole-element actual (no trailing range select).
module sub(input logic [15:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i[7:0];
endmodule
module dut(input logic [1:0] k, output logic [7:0] o);
  logic [15:0] arr [4][2];
  sub u (.d_i(arr[k][1]), .q_o(o));
endmodule
