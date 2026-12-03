interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref #(
  parameter int BUS_WIDTH = 32
)(
  bus_if.register register_if
);
  localparam int HALF_WIDTH = BUS_WIDTH / 2;
  logic [HALF_WIDTH-1:0] write_data;
  always_comb begin
    write_data = register_if.write_data[1*HALF_WIDTH+:HALF_WIDTH];
  end
endmodule

module top;
  bus_if b();
  unref u(.register_if(b));
endmodule
