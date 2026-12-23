typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input s_t a [2], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    s_t n [2];
    assign n = a;
    sub u (.p(n), .o(o[i]));
  end
endmodule
