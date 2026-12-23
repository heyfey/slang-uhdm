module kid #(parameter int W = 8) (input logic [W-1:0] x, input logic y, output logic z);
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, input logic c, output logic [7:0] o, output logic p);
  
  kid #(.W(8)) u ({a, b}, c, p);
endmodule
