package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module dut (output logic [15:0] o);
   typedef pkg::s_t r_t;
   localparam r_t P = '{a: 8'd1, b: 8'd2};
   assign o = P;
endmodule
