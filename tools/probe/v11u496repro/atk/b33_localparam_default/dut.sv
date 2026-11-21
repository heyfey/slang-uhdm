package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module dut (output logic [3:0] q);
  localparam logic [3:0] L = p1::X;
  assign q = L;
endmodule
