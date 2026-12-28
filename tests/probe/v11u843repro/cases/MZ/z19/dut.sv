`define W 8 // c
module top(output logic [7:0] o);
  wire [7:0] w = `W 'h20;
  localparam L = 1;
  assign o = L;
endmodule
