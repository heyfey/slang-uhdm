// control for § typeParamArrLeafIsVar547: a plain package typedef stays a net
package pk;
  typedef struct packed { logic [1:0] err; logic [7:0] id; } resp_t;
endpackage
module mid (input logic [9:0] d, output logic [9:0] o);
  pk::resp_t arb [1:0];
  assign arb[0] = d;
  assign arb[1] = ~d;
  assign o = arb[0] ^ arb[1];
endmodule
module dut(input logic [9:0] d, output logic [9:0] o);
  mid u (.d(d), .o(o));
endmodule
