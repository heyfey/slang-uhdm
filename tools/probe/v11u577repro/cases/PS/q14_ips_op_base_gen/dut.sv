// § modConnVarSelTrailSelName577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, input logic [1:0] j, output logic [7:0] o [2]);
  logic [15:0] arr [4];
  for (genvar i = 0; i < 2; i++) begin : g
    sub u (.d_i(arr[k][j+i -: 8]), .q_o(o[i]));
  end
endmodule
