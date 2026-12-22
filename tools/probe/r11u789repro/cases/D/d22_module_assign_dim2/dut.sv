// pass 789 grid D: d02 as a module-level continuous assignment
module dut (input logic [3:0] d [5], output logic [7:0] o);
  assign o = $high(d, 2);
endmodule
