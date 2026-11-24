module top(output logic [31:0] o, output logic [31:0] p, output logic [31:0] q);
   typedef logic [2:0] size_t;
   localparam int unsigned A = size_t'(13);
   localparam int unsigned B = logic'(13);
   localparam int unsigned C = int'(13);
   assign o = A;
   assign p = B;
   assign q = C;
endmodule
