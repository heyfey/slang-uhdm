module top(output logic [7:0] o, output int p);
   wire [7:0] w = logic'(5);
   wire [31:0] v = int'(7);
   assign o = w;
   assign p = v;
endmodule
