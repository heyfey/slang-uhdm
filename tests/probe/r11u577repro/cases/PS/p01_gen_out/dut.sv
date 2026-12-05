// A part select trailing a multi-dimension select that is a module child's
// actual, in a generate loop (uhdm2rtlil inst_arr_dyn_read, reduced).
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [31:0] d, input logic [1:0] s, output logic [7:0] o);
  logic [15:0] arr [4];
  for (genvar i = 0; i < 4; i++) begin : g
    sub u (.d_i(d[i*8 +: 8]), .q_o(arr[i][7:0]));
  end
  assign o = arr[s][7:0];
endmodule
