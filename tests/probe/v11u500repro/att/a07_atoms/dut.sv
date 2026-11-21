// v11u500 attack: atom defaults (int, byte, shortint) overridden by longint / bit.
module leaf #(parameter type i_t = int, parameter type b_t = byte, parameter type s_t = shortint) (output logic o);
  localparam int I = $bits(i_t);
  localparam int B = $bits(b_t);
  localparam int S = $bits(s_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.i_t(longint), .b_t(bit), .s_t(bit [2:0])) u2 (.o(o2));
endmodule
