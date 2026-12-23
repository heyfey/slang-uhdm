// § varPortUnpackedIsArrayVar547: a non-ANSI `output var` port declaration
module dut(a, o);
  input logic [3:0] a;
  output var logic [3:0] o [2];
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
