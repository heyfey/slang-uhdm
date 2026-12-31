typedef struct packed { logic x; logic [2:0] y; } s_t;
interface ifc(a);
  input s_t [1:0] a;
endinterface
module top;
  s_t [1:0] a;
  ifc u(.a(a));
endmodule
