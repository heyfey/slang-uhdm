package p;
  typedef logic [31:0] reps_t;
  typedef struct packed {
    reps_t    reps;
    reps_t    dst;
  } d_req_t;
  typedef struct packed {
    logic [7:0]   burst;
    d_req_t [1:0] d_req;
  } nd_req_t;
endpackage
module mid (input logic v, input logic [31:0] w, input p::nd_req_t nd_req_i, output logic [63:0] rep_o);
  for (genvar d = 2; d <= 3; d++) begin : gen_dim
    assign rep_o[(d-2)*32 +: 32] = v ? nd_req_i.d_req[d-2].reps[31:0] : 32'h0;
  end
endmodule
module dut (input logic v, input logic [31:0] w, input logic [135:0] req_i, output logic [63:0] rep_o);
  mid u_m (.v(v), .w(w), .nd_req_i(req_i), .rep_o(rep_o));
endmodule
