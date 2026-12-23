// v11u797: two module-local structs with the same member name, each read by member, two instances
module leaf #(parameter int N = 1) (output logic [7:0] a, output logic [3:0] b);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  typedef struct packed { logic [3:0] hi; logic [7:0] lo; } qr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  localparam qr_t Q = '{hi: 4'd5, lo: 8'd6};
  assign a = P.hi;
  assign b = Q.hi;
endmodule
module dut (output logic [7:0] a0, output logic [3:0] b0, output logic [7:0] a1, output logic [3:0] b1);
  leaf u0 (.a(a0), .b(b0));
  leaf #(.N(2)) u1 (.a(a1), .b(b1));
endmodule
