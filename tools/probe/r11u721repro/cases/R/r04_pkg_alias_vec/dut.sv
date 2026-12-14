package p;
  typedef logic [3:0] nib_t;
endpackage
module dut (input logic i, output logic [3:0] y);
  typedef p::nib_t rule_t;
  localparam rule_t [1:0] PKD = '{4'd9, 4'd11};
  assign y = PKD[i];
endmodule
