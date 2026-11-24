module sub(output logic o, output int p, output logic [7:0] q);
   assign o = logic'(1);
   assign p = int'(3);
   assign q = logic'(5);
endmodule
module top(output logic o, output int p, output logic [7:0] q);
   sub u(.o(o), .p(p), .q(q));
endmodule
