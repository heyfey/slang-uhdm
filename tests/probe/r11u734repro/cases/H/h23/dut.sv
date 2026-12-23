module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (input logic clk, output logic [Width-1:0] o);
  always_ff @(posedge clk) o <= RV;
endmodule
module top (input logic clk, output logic [4:0] o);
  typedef struct packed {logic a; logic [1:0] m; logic b; logic c;} s_t;
  localparam s_t R = '{a: 1'b0, m: 2'b00, b: 1'b0, c: 1'b1};
  csr #(.Width($bits(s_t)), .RV({R})) u(.clk, .o);
endmodule
