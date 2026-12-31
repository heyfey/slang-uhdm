module sram #(
    parameter DATA_WIDTH = 64
)();
  localparam DATA_WIDTH_ALIGNED = ((DATA_WIDTH+63)/64)*64;
  localparam USER_WIDTH_ALIGNED = DATA_WIDTH_ALIGNED;
  localparam BE_WIDTH_ALIGNED   = (((DATA_WIDTH+7)/8+7)/8)*8;
  localparam C = BE_WIDTH_ALIGNED;
endmodule
module top;
  sram #(.DATA_WIDTH(20)) u();
  sram v();
endmodule
