package cfgpk;
  typedef enum logic [1:0] {IDLE, RUN, HALT} mode_e;
  typedef struct packed { logic [7:0] lo; logic [3:0] hi; } inner_t;
  typedef struct packed { inner_t in; logic [5:0] w; } outer_t;
  typedef struct packed { logic [9:0] fa; logic [2:0] fb; } rec_t;
  localparam rec_t RP = '{fa: 10'd77, fb: 3'd5};
  localparam outer_t OP = '{in: '{lo: 8'h3C, hi: 4'hA}, w: 6'd9};
endpackage
module top(output logic [9:0] y);
  localparam cfgpk::rec_t ARR [2] = '{'{fa: 10'd1, fb: 3'd2}, '{fa: 10'd3, fb: 3'd4}};
  assign y = ARR[1].fa;
endmodule
