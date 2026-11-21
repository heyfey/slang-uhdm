// r11u500 TB: `localparam type` argument.
module dut #(parameter int N = 3) (output logic o);
  localparam type TL = logic [N-1:0];
  localparam int D = $bits(TL);
  localparam int E = 2 * $bits(TL);
  assign o = '0;
endmodule
