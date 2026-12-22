// pass 789 grid D: a two-dimensional packed port, `$high(v, 2)`
module dut (input logic [7:0][3:0] v, output logic [7:0] o);
  wire [7:0] w = $high(v, 2);
  assign o = w;
endmodule
