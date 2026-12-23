// a $unit:: enum member read
typedef enum logic [1:0] {IDLE, RUN, DONE} st_t;
module dut(input st_t s, output logic z);
  assign z = (s == $unit::RUN);
endmodule
