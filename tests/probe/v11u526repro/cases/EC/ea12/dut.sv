// package enum, casts of package parameters, read through an import
package pk;
  localparam int unsigned WID = 4;
  localparam int SB = 2;
  typedef enum logic [WID-1:0] { IDLE = WID'(0), RUN = WID'(SB * 3), DONE = 4'(SB), ERR = int'(9) } st_t;
endpackage
module top import pk::*; (input logic c, output logic [3:0] o);
  st_t s;
  always_comb s = c ? RUN : ERR;
  assign o = s;
endmodule
