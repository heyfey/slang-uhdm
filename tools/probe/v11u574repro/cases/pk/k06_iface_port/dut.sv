typedef struct packed { logic v; } s_t;
interface itf (input s_t [1:0][1:0] a);
endinterface
module dut (input s_t [1:0][1:0] x);
  itf i(.a(x));
endmodule
