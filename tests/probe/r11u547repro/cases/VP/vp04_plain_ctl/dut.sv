// control for § varPortUnpackedIsArrayVar547: no `var` keyword
module dut(input logic [7:0] a, output logic [7:0] o [2]);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
