module m (o);
   output [7:0] o;
   logic [7:0] w [1:0];
   assign o = w[0];
endmodule
