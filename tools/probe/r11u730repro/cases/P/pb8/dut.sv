package pack;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam logic [7:0] S = 8'hA5;
  parameter s_t P = '{S, S};
endpackage
module sub(output logic [15:0] o);
  import pack::*;
  assign o = P;
endmodule
module dut(output logic [15:0] o1, o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
