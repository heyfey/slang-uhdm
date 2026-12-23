// § modConnVarSelTrailSelName577 (residue of pass 577: tools/probe/r11u577repro/README.md)
// A bound written with a parameter.
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut #(parameter int W = 8) (input logic [1:0] k, output logic [7:0] o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][W-1:0]), .q_o(o));
endmodule
