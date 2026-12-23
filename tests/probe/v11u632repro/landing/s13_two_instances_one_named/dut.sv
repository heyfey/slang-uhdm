module kid (input logic [7:0] x, input logic y, output logic z);
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, input logic c, output logic p, output logic q);
  kid u ({a, b}, c, p);
  kid v (.x({a, b}), .y(c), .z(q));
endmodule
