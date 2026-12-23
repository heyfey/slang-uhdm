module kid (input logic [7:0] x, input logic y, output logic z);
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, input logic c, output logic [1:0] p);
  kid u [1:0] ({a, b}, c, p);
endmodule
