module top(output logic o, output int p, output logic [7:0] q);
   localparam int P = 5;
   assign o = logic'(P);
   assign p = int'(P);
   assign q = logic'(P);
endmodule
