module top(output logic [31:0] o, output logic [31:0] p, output logic [31:0] q);
   typedef logic t1_t;
   localparam int unsigned A = reg'(13);
   localparam int unsigned B = t1_t'(13);
   localparam logic [7:0] C = logic'(8'h3);
   assign o = A;
   assign p = B;
   assign q = C;
endmodule
