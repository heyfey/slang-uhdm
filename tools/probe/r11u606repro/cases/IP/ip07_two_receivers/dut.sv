interface bus_if #(parameter DATA_WIDTH = 16);
  logic [DATA_WIDTH-1:0] data;
  modport master(output data);
endinterface
module bus_master (bus_if.master bus, input wire [bus.DATA_WIDTH-1:0] din);
  assign bus.data = din;
endmodule
module dut (input logic [7:0] din, input logic [3:0] din2, output logic [7:0] dout, output logic [3:0] dout2);
  bus_if #(.DATA_WIDTH(8)) bus();
  bus_if #(.DATA_WIDTH(4)) bus2();
  bus_master m0(bus, din);
  bus_master m1(bus2, din2);
  assign dout = bus.data;
  assign dout2 = bus2.data;
endmodule
