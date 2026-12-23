package p;
  localparam int W = 6;
endpackage
module dut (input logic [23:0] a, output logic [23:0] o);
  assign o = {<<p::W{a}};
endmodule
