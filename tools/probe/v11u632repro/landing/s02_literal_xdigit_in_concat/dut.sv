module kid (input logic [7:0] x, input logic y, output logic z);
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, input logic c, output logic [7:0] o, output logic p);
  
  kid  u ({a, 4'bx1z0}, c, p);
endmodule
