// pass 789 grid D: an element of a two-dimensional packed port, `$high(v[0])`
module dut (input logic [7:0][3:0] v, output logic [7:0] o);
  wire [7:0] w = $high(v[0]);
  assign o = w;
endmodule
