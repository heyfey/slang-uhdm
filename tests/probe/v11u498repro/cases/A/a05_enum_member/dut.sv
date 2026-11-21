package ep;
  typedef enum logic [1:0] {OFF, ON, HOLD} st_e;
  typedef struct packed { st_e mode; logic [5:0] lvl; } ctl_t;
  localparam ctl_t CT = '{mode: HOLD, lvl: 6'd17};
endpackage
module top(output logic [1:0] y);
  assign y = ep::CT.mode;
endmodule
