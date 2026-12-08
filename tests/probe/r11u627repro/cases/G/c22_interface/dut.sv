typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
interface ifc #(parameter type T = d_t);
  T [3:0] x;
endinterface
module top (output logic [7:0] o);
  ifc i();
  assign i.x = '0;
  assign o = i.x[0].a;
endmodule
