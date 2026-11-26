// typeParamArrLeafIsVar547: v11u547 attack TA/d12_always_ff_var
package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module mid #(parameter type T = logic) (input logic clk, input logic [7:0] d, output logic [7:0] o);
  T r [1:0];
  always_ff @(posedge clk) begin
    r[0] <= d;
    r[1] <= r[0];
  end
  assign o = r[1];
endmodule
module dut(input logic clk, input logic [7:0] d, output logic [7:0] o);
  mid #(.T(pk::s_t)) u (.clk(clk), .d(d), .o(o));
endmodule
