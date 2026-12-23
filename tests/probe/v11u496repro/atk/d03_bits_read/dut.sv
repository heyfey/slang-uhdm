package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [5:0] X = {C0, 4'b1010};
endpackage
module dut (output logic [31:0] q);
  localparam int W = $bits(p1::X);
  assign q = W;
endmodule
