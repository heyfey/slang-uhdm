package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  parameter logic [X:0] Y = {X, 12'h0};
endpackage
module dut (output logic [15:0] o);
  assign o = p1::Y;
endmodule
