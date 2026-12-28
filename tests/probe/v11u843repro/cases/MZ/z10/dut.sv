`define L 8'h20 // c
module top(output logic [7:0] o);
  localparam L = `L;
  assign o = L;
endmodule
