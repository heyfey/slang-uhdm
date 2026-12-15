package p;
  typedef struct packed { logic [1:0] kind; logic [3:0] v; } s_t;
  parameter s_t Tab [3] = '{'{kind: 2'd1, v: 4'd2}, '{kind: 2'd2, v: 4'd5}, '{kind: 2'd1, v: 4'd7}};
endpackage
module leaf import p::*; #(parameter s_t Sel = '{kind: 2'd2, v: 4'd5}) (output logic [2:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    case (Tab[k] == Sel)
      1'b1: begin : hit assign q[k] = 1'b1; end
      default: begin : miss assign q[k] = 1'b0; end
    endcase
  end
endmodule
module dut (output logic [2:0] q0);
  leaf u0 (.q(q0));
endmodule
