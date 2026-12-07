typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input s_t a [2], output logic [7:0] o);
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
