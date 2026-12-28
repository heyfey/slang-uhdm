`define L 8 'h20
module top(output logic [7:0] o);
  localparam L = `L;
  assign o = L;
endmodule
