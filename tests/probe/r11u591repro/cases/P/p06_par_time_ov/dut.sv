`timescale 1ns/1ps
module child #(parameter time P = 5ns) (output logic [63:0] o);
  assign o = P;
endmodule
module dut(output logic [63:0] o);
  child #(.P(7ns)) u(.o(o));
endmodule
