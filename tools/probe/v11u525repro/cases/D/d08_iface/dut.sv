typedef struct packed { logic [3:0] a; logic b; } t;
interface ifc;
  wire t [2:0] w;
endinterface
module dut(input logic [14:0] x, output logic [14:0] y);
  ifc i();
  assign i.w = x;
  assign y = i.w;
endmodule
