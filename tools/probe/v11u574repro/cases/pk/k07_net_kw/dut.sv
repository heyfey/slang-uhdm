typedef struct packed { logic v; } s_t;
module dut (input wire s_t [1:0][1:0] a, output var s_t [1:0][1:0] o);
  assign o = a;
endmodule
