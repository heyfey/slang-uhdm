// r11u506 B/b32: size cast of a negative literal by a parameter, folded in a cont assign
module dut #(parameter int W = 3) (output logic [7:0] o);
  assign o = W'(-1);
endmodule
