module sub(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: 4'h3};
  localparam s_t T [2] = '{1: D, default: D};
  assign o = 8'h0;
endmodule
module mid(output logic [7:0] o);
  sub s(.o(o));
endmodule
module dut(output logic [7:0] o);
  mid m(.o(o));
endmodule
