package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t T [3] = '{'{a: 4'd1, b: 4'd2}, '{a: 4'd3, b: 4'd4}, '{a: 4'd5, b: 4'd6}};
  localparam int I [3] = '{7, 8, 9};
  localparam s_t L [3] = '{8'h12, 8'h34, 8'h56};
endpackage
package q;
  localparam logic [2:0][7:0] PT = {8'd9, 8'd8, 8'd7};
endpackage
module dut import q::*; (output logic [7:0] o);
  assign o = PT[1];
endmodule
