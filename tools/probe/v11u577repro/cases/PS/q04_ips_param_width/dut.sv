// § modConnVarSelTrailSelName577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut #(parameter int W = 8) (input logic [1:0] k, input logic [2:0] j, output logic [7:0] o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][j +: W]), .q_o(o));
endmodule
