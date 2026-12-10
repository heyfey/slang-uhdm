package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage

module lf #(parameter type U = logic [5:0]) (input U i, output U o);
  assign o = i;
endmodule
module dut (input logic [1:0][5:0] a, output logic [1:0][5:0] b);
  for (genvar g = 0; g < 2; g++) begin : gk
    lf #(.U(pq::rec_t)) c0 (.i(a[g]), .o(b[g]));
  end
endmodule
