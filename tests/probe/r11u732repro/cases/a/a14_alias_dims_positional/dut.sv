package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module dut (output logic [31:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [1:0] P = '{'{8'd1, 8'd2}, '{8'd3, 8'd4}};
   assign o = P;
endmodule
