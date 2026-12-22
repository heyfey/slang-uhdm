// pass 789 grid D: d03 with the element index a parameter
module dut #(parameter int I = 2) (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d[I]);
  assign o = w;
endmodule
