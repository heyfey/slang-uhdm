typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input logic [7:0] p, output logic [7:0] o); assign o = p; endmodule
module dut(input s_t a [2], output logic [7:0] o);
  sub u (.p(a[0] ^ 8'h1), .o(o));
endmodule
