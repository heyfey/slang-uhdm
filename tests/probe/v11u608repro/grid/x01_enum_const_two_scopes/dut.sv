package p;
  typedef enum logic [1:0] { IDLE, RUN } st_t;
endpackage
module top (output logic [1:0] o);
  import p::*;
  typedef enum logic [1:0] { IDLE2, RUN2 } st2_t;
  st_t s; st2_t t;
  assign s = RUN; assign t = RUN2;
  assign o = s ^ t;
endmodule
