package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module dut (output logic [47:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [2:0] P = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}, '{a: 8'd5, b: 8'd6}};
   assign o = P;
endmodule
