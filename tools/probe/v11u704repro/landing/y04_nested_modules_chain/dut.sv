package p;
  typedef struct packed { logic [7:0] data; logic valid; } kd_t;
endpackage
module leaf #(parameter int W = 1) (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module mid #(parameter int N = 2, parameter logic [1:0][15:0] T = {16'd2, 16'd1})
  (input p::kd_t [N-1:0] d, output logic [N-1:0][7:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    localparam int unsigned STEP = T[k % 2];
    logic [7:0] w;
    leaf #(.W($bits(d[k].data))) l (.a(d[k].data), .b(w));
    assign o[k] = w + 8'(STEP);
  end
endmodule
module top (input p::kd_t [1:0] d, input p::kd_t [3:0] e, output logic [1:0][7:0] o0, output logic [3:0][7:0] o1, output logic [1:0][7:0] o2 [2]);
  mid m0 (.d(d), .o(o0));
  mid #(.N(4), .T({16'd5, 16'd6})) m1 (.d(e), .o(o1));
  for (genvar j = 0; j < 2; j++) begin : outer
    mid m (.d(e[2*j +: 2]), .o(o2[j]));
  end
endmodule
