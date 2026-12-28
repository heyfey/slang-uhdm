`define W 8 // c
`define V `W // d
module top(output logic [7:0] o);
  localparam L = `V'h20;
  assign o = L;
endmodule
