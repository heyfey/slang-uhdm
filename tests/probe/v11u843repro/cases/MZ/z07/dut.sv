`define W 8
module top(output logic [7:0] o);
  localparam L = 8 'h20;
  assign o = L;
endmodule
