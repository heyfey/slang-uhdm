// varPortUnpackedIsArrayVar547: v11u547 attack VP/c08_sub_instance
module sub(input logic [3:0] a, output var logic [3:0] o [2]);
  assign o[0] = a;
  assign o[1] = ~a;
endmodule
module dut(input logic [3:0] a, output logic [3:0] y);
  logic [3:0] w [2];
  sub u (.a(a), .o(w));
  assign y = w[0] | w[1];
endmodule
