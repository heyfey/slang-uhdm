package r;
  parameter int NC = 4;
  parameter int NA = 40;
endpackage
package q;
  localparam int unsigned NC = r::NC;
  localparam int unsigned NA = r::NA;
  typedef enum logic [2:0] {Idle = 3'b000, Timeout = 3'b001} cstate_e;
  typedef struct packed {
    logic    [NA-1:0]          cause;
    logic    [NC-1:0][15:0]    accum_cnt;
    cstate_e [NC-1:0]          esc_state;
  } dump_t;
  parameter dump_t D = '{
    cause: '0,
    accum_cnt: '0,
    esc_state: {NC{Idle}}
  };
endpackage
module c import q::*; (input logic [7:0] i, output logic [7:0] o);
  assign o = {D.esc_state[1:0], D.accum_cnt[0][1:0]} ^ i;
endmodule
module dut(input logic [7:0] i, output logic [7:0] o);
  c u(.i(i), .o(o));
endmodule
