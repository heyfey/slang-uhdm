typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ii(input s_t p [2]); logic [7:0] o; assign o = p[0]; endinterface
module dut(input s_t a [2], output logic [7:0] o);
  ii x (.p(a));
  assign o = x.o;
endmodule
