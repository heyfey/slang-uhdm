module sub(output logic [7:0] o, output logic [7:0] p);
   typedef logic [3:0] t_t;
   assign o = t_t'(21);
   assign p = logic'(5);
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
   sub u(.o(o), .p(p));
endmodule
