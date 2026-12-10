module dut #(parameter int W = 1);
  typedef enum {RED, GREEN, BLUE} color_e;
  localparam int Q = BLUE+2;
  parameter int R = BLUE+2;
endmodule
