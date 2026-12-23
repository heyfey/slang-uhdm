interface bus_if #(parameter DATA_WIDTH = 16);
  logic [DATA_WIDTH-1:0] data;
  modport master(output data);
endinterface
module bus_master #(parameter K = 1) (bus_if.master bus, input wire [bus.DATA_WIDTH-K:0] din);
  assign bus.data = din;
endmodule
module dut (input logic [7:0] din, output logic [7:0] dout);
  bus_if #(.DATA_WIDTH(8)) bus();
  bus_master m0(bus, din);
  assign dout = bus.data;
endmodule
