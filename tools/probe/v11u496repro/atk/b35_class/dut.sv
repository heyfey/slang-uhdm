package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
class cls;
  logic [3:0] v = p1::X;
endclass
module dut (output logic [3:0] q);
  assign q = p1::X;
endmodule
