`timescale 1ns/1ps
module child(input time d = 5ns, output logic [63:0] o);
  assign o = d;
endmodule
module dut(output logic [63:0] o);
  child u(.o(o));
endmodule
