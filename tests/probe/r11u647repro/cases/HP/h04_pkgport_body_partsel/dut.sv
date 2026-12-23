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

module mid (
  input  p::nd_req_t nd_req_i,
  output logic [63:0] rep_o
);
  assign rep_o[31:0] = nd_req_i.d_req[0].reps[31:0];
  assign rep_o[63:32] = '0;
endmodule

module dut (input logic [135:0] req_i, output logic [63:0] rep_o);
  mid u_m (.nd_req_i(req_i), .rep_o(rep_o));
endmodule
