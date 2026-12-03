interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref #(
  parameter int BUS_WIDTH = 32
)(
  bus_if.register register_if,
  output logic [15:0] o
);
  localparam int HALF_WIDTH = BUS_WIDTH / 2;
  assign o = register_if.write_data[1*HALF_WIDTH+:HALF_WIDTH];
endmodule

module top;
endmodule
