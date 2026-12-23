package zz;
  typedef struct packed { logic [6:0] f; logic g; } rec_t;
endpackage
module leaf #(parameter int unsigned N_BITS = 4) (input logic [N_BITS-1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (input zz::rec_t [3:0] rr, output logic [3:0] ys);
  for (genvar i = 0; i < 4; i++) begin : gg
    leaf #(.N_BITS($bits(rr[i].f))) l (.a(rr[i].f), .y(ys[i]));
  end
endmodule
