`define W 8 // c
module top(output logic [7:0] o);
  localparam L = `W 'h20 + `W 'h01;
  assign o = L;
endmodule
