package p1;
  localparam logic [1:0] C0 = 2'b01;
  localparam logic [3:0] X = {C0, C0};
endpackage
module dut (input logic [3:0] i, output logic o);
  assign o = (i == p1::X);
endmodule
