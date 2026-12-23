interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module leaf(input logic [15:0] a, output logic [15:0] y);
  assign y = a;
endmodule
module unref #(parameter int BUS_WIDTH = 32)(bus_if.register register_if, output logic [15:0] o);
  localparam int HALF_WIDTH = BUS_WIDTH / 2;
  leaf l(.a(register_if.write_data[1*HALF_WIDTH+:HALF_WIDTH]), .y(o));
endmodule

module top;
  bus_if b();
  logic [15:0] o;
  unref u(.register_if(b), .o(o));
endmodule
