`define W 8
`define T `W 'hA5
module top(output logic [7:0] o);
  localparam L = `T;
  assign o = L;
endmodule
