// The generate loop of p01 with the part select on an input actual.
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(output logic [31:0] o);
  logic [15:0] arr [4];
  for (genvar i = 0; i < 4; i++) begin : g
    sub u (.d_i(arr[i][7:0]), .q_o(o[i*8 +: 8]));
  end
endmodule
