`define LIT(n) n'h1
module top(output logic [7:0] o);
  localparam L = `LIT( 5 );
  assign o = L;
endmodule
