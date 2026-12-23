package p;
  localparam int unsigned N = 2;
  typedef logic [7:0] row_t;
  typedef row_t [0:N-1] tab_t;
endpackage
module dut #(parameter p::tab_t P = '{8'd1, 8'd2}) (input logic i, output logic [7:0] o);
  assign o = P[i];
endmodule
