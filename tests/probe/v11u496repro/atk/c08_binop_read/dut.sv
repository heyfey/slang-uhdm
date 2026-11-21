package p1;
  parameter bit [3:0] X = {2'b10, 2'b01};
endpackage
module dut (output logic [4:0] o);
  assign o = p1::X + 5'd1;
endmodule
