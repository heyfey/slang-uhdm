package p;
  typedef struct packed { logic [1:0] v; logic [3:0] s; } t;
  parameter t [1:0] P = '{'{v: 2'd1, s: 4'd2}, '{v: 2'd0, s: 4'd3}};
endpackage
module dut import p::*; (output logic [7:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    if (P[k].v == 2'd1) begin : a
      assign o[P[k].s] = 1'b1;
    end
  end
endmodule
