module top (output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  task automatic clr();
    m = '{default: D};
  endtask
  initial clr();
  assign o = m[1];
endmodule
