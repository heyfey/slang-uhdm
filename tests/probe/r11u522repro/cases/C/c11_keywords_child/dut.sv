module sub(output logic [15:0] a, output logic [15:0] b, output logic [15:0] c, output logic [15:0] d, output logic [15:0] e);
   assign a = byte'(3);
   assign b = shortint'(3);
   assign c = bit'(3);
   assign d = integer'(3);
   assign e = longint'(3);
endmodule
module top(output logic [15:0] a, output logic [15:0] b, output logic [15:0] c, output logic [15:0] d, output logic [15:0] e);
   sub u(.*);
endmodule
