interface bi #(parameter int W = 8);
  logic [W-1:0] arr [2];
endinterface
module dut #(parameter int W = 8) (bi bus, input logic [W-1:0] d, output logic [W-1:0] y);
  assign y = bus.arr[1][0+:W/2];
endmodule
module top(input logic [7:0] d, output logic [7:0] y);
  bi b();
  dut u(.bus(b), .d(d), .y(y));
endmodule
