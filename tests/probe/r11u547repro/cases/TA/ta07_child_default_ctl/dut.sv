// control for § typeParamArrLeafIsVar547: a child instance on the type parameter's default
package pk;
  typedef struct packed { logic [1:0] err; logic [7:0] id; } resp_t;
endpackage
module mid #(parameter type T = pk::resp_t) (input logic [9:0] d, output logic [9:0] o);
  T arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [9:0] d, output logic [9:0] o);
  mid u (.d(d), .o(o));
endmodule
