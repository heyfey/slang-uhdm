package p1;
  parameter int N = 12;
  parameter logic [7:0] X = {4'($clog2(N)), 4'($bits(N))};
endpackage
module dut (output logic [7:0] o);
  assign o = p1::X;
endmodule
