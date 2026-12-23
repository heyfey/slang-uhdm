package pk;
  typedef struct packed { logic [7:0] u; logic [7:0] d; } c_t;
  localparam c_t C = '{u: 8'h35, d: 8'hA6};
endpackage
module kid #(parameter pk::c_t CFG = pk::C) (output logic o);
  localparam logic B = CFG.d[0];
  assign o = B;
endmodule
module dut(output logic o); kid k0 (.o(o)); endmodule
