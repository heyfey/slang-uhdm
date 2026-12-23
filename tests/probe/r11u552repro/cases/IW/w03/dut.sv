module unref #(
  parameter int BUS_WIDTH = 32
)(
  input logic [31:0] wd
);
  localparam int HALF_WIDTH = BUS_WIDTH / 2;
  logic [HALF_WIDTH-1:0] write_data;
  always_comb begin
    write_data = wd[1*HALF_WIDTH+:HALF_WIDTH];
  end
endmodule

module top;
endmodule
