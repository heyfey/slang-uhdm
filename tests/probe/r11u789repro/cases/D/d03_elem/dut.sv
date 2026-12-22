// pass 789 grid D: d01 with `$high(d[0])` (an element: the packed dimension)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d[0]);
  assign o = w;
endmodule
