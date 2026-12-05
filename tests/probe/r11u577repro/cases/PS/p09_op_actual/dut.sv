// The select inside an operation actual (§ modConnIdxNestedNames317's arm).
module sub(input logic [7:0] d_i, output logic [7:0] q_o);
  assign q_o = d_i + 8'h11;
endmodule
module dut(input logic [1:0] k, input logic [7:0] m, output logic [7:0] o);
  logic [15:0] arr [4];
  sub u (.d_i(arr[k][7:0] & m), .q_o(o));
endmodule
