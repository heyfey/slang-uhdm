`timescale 1ns/1ps
module child (output logic [63:0] o);
  assign o = 2ns;
endmodule
module dut (output logic [63:0] o);
  child u (.o(o));
endmodule
