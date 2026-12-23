// r11u500 TB: the same child, type parameter at its default (no override).
module child #(parameter type id_t = logic [1:0], localparam int DEPTH = (1 << $bits(id_t))) (input id_t i, output logic o);
  assign o = i;
endmodule
module dut(input logic [1:0] i, output logic o);
  child u (.i(i), .o(o));
endmodule
