module leaf (output logic [5:0] q [3]);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  for (genvar k = 0; k < 3; k++) begin : g
    if (k != 1) begin : h
      localparam pa_t C = '{sel: 2'd2, addr: 4'(k)};
      assign q[k] = C;
    end else begin : z
      assign q[k] = '0;
    end
  end
endmodule
module top (output logic [5:0] q0 [3]);
  leaf u0 (.q(q0));
endmodule
