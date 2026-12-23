package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module dut import pkg::*; (output logic [31:0] o);
   typedef s_t r_t;
   localparam r_t [1:0] P = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
   assign o = P;
endmodule
