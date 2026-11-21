package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, C0};
endpackage
module sub #(parameter logic [3:0] P = 4'h0) (input logic [3:0] i, output logic o);
  assign o = (i == P);
endmodule
module dut (input logic [3:0] i, output logic o);
  sub #(.P(p1::X)) u (.i(i), .o(o));
endmodule
