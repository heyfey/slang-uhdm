module top(input logic [7:0] i, output logic o, output int p);
   assign o = logic'(i);
   assign p = int'(i);
endmodule
