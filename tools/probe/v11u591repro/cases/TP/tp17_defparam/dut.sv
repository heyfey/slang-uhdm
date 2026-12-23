`timescale 1ns/1ps
module child #(parameter time P = 4'h5) (output logic [63:0] o);
  assign o = P;
endmodule
module dut(output logic [63:0] o);
  child u(.o(o));
  defparam u.P = 8'hA;
endmodule
