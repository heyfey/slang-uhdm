package pkg;
   typedef logic [7:0] s_t;
endpackage
module dut (output logic [15:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [1:0] P = '{8'd1, 8'd2};
   assign o = P;
endmodule
