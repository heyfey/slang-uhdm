parameter logic [1:0] C0 = 2'b01;
parameter logic [3:0] X = {C0, C0};
module dut (input logic [3:0] i, output logic o);
  assign o = (i == X);
endmodule
