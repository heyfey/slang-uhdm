// v11u797: a checker module with a local struct read by member, bound into a module instantiated twice
module chk (output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  assign a = P.hi;
endmodule
module leaf (input logic i, output logic o);
  logic [7:0] w;
  assign o = i;
endmodule
bind leaf chk c (.a(w));
module dut (input logic i, output logic o0, output logic o1);
  leaf u0 (.i(i), .o(o0));
  leaf u1 (.i(i), .o(o1));
endmodule
