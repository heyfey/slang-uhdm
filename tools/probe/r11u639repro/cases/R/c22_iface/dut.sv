typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
interface ifc;
  l2_t s;
  assign s = l2_t'{a: 4'd5, default: '0};
endinterface
module dut (output logic [7:0] o);
  ifc i();
  assign o = i.s;
endmodule
