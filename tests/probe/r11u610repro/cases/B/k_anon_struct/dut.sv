module sub(input struct packed { logic [3:0] a; logic [3:0] b; } p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input struct packed { logic [3:0] a; logic [3:0] b; } a [2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule
