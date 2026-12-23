package pk;
  typedef enum logic [7:0] {IDLE, RUN[2] = 8'd10, DONE} st_e;
endpackage
module top(); pk::st_e s = pk::RUN1; endmodule
