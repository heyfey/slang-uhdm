interface bus_if;
  logic [31:0] write_data;
  modport register (input write_data);
endinterface

module unref (
  bus_if.register register_if
);
  localparam int HALF_WIDTH = 16;
  logic [HALF_WIDTH-1:0] write_data;
  always_comb begin
    write_data = register_if.write_data[HALF_WIDTH+:HALF_WIDTH];
  end
endmodule

module top;
endmodule
