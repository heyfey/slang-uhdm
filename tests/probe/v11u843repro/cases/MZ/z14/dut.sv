`define W 8 // c
`define T(v) `W v
module top(output logic [7:0] o);
  localparam L = `T('hA5);
  assign o = L;
endmodule
