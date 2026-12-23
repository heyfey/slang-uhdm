module top(output logic [7:0] o, output logic [7:0] p);
   typedef logic [3:0] t_t;
   assign o = t_t'(21);
   assign p = 4'(21);
endmodule
