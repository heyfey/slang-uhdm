package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module sub #(parameter logic [3:0] P = p1::X) (output logic [3:0] q);
  assign q = P;
endmodule
module dut (output logic [3:0] o, output logic [3:0] r);
  sub u (.q(o));
  assign r = u.P;
endmodule
