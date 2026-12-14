package pkg;
   typedef struct packed { logic [3:0] a; logic [11:0] b; } s_t;
endpackage
module dut (output logic [31:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [1:0] P = '{'{a: 4'd1, b: 12'd2}, '{a: 4'd3, b: 12'd4}};
   assign o = P;
endmodule
