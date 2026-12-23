module child (input [127:0] i, output [127:0] o);
  assign o = i;
endmodule
module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  child u(.i({A, 1'b0}), .o(w));
endmodule
