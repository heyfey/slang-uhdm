package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
endpackage
module dut (output logic [7:0] o);
  localparam logic [7:0] L = {p1::X, p1::X};
  assign o = L;
endmodule
