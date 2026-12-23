package pkg;
   typedef struct packed { logic [3:0] a; logic [3:0] b; logic [7:0] c; } s_t;
endpackage
module dut (output logic [31:0] o);
   typedef pkg::s_t r_t;
   localparam r_t [1:0] P = '{'{a: 4'd1, b: 4'd2, c: 8'd5}, '{a: 4'd3, b: 4'd4, c: 8'd6}};
   assign o = P;
endmodule
