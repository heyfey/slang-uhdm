module dut (output logic o);
  typedef enum logic [1:0] { IDLE = 2'd0, RUN = 2'd1 } st_t;
  localparam st_t ST = RUN;
  localparam bit IS_IDLE = (ST === IDLE);
  assign o = IS_IDLE;
endmodule
