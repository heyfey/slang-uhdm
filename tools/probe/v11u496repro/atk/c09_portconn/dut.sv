package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
endpackage
module sub (input logic [3:0] d, output logic [3:0] q);
  assign q = d;
endmodule
module dut (output logic [3:0] o);
  sub u (.d(p1::X), .q(o));
endmodule
