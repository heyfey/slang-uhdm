// A generate block, a signal index.
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, output logic [7:0] o);
  logic [15:0] arr [4];
  if (1) begin : g
    sub u (.d_i(arr[k][7:0]), .q_o(o));
  end
endmodule
