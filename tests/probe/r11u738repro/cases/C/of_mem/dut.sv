module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
package pk;
  parameter int P = 10;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
endpackage
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  localparam pk::s_t S = '{a: 4'd2, b: 4'd3};
  leaf #(.U(S.a == 2)) l0 (.o(o));
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
