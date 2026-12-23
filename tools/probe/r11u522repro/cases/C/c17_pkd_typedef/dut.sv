module top(output logic [15:0] o, output logic [15:0] p);
   typedef logic [1:0][3:0] pk_t;
   typedef bit [3:0] bv_t;
   assign o = pk_t'(16'h1234);
   assign p = bv_t'(21);
endmodule
