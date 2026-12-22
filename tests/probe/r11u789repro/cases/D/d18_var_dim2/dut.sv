// pass 789 grid D: d02 with a module variable as the array
module dut (output logic [7:0] o);
  logic [3:0] d [5];
  wire [7:0] w = $high(d, 2);
  assign o = w;
endmodule
