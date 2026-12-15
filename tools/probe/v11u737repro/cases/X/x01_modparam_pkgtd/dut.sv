package p;
  localparam int unsigned N = 2;
  typedef logic [0:2][7:0] row_t;
  typedef row_t [0:N-1] tab_t;
endpackage
module dut #(parameter p::tab_t P = '{'{8'd1, 8'd2, 8'd3}, '{8'd4, 8'd5, 8'd6}}) (input logic [1:0] i, output logic [7:0] o);
  assign o = P[0][i];
endmodule
