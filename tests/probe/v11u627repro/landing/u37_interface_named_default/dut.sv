typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
interface ifc #(parameter type T = d_t);
  T [1:0] q;
  assign q = '1;
endinterface
module top;
  ifc u ();
endmodule
