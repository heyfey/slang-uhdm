`define W 8
`define V `W
module top(output logic [7:0] o);
  localparam L = `V 'h20;
  assign o = L;
endmodule
