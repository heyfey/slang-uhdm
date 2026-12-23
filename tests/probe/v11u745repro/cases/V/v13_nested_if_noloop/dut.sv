package p;
  typedef struct packed { logic [1:0] kind; logic [3:0] v; } s_t;
  parameter s_t Tab [3] = '{'{kind: 2'd1, v: 4'd2}, '{kind: 2'd2, v: 4'd5}, '{kind: 2'd1, v: 4'd7}};
endpackage
module leaf import p::*; #(parameter s_t Sel = '{kind: 2'd2, v: 4'd5}) (output logic q);
  if (1) begin : a
    if (Tab[1] == Sel) begin : hit assign q = 1'b1; end
    else begin : miss assign q = 1'b0; end
  end
endmodule
module dut (output logic q0);
  leaf u0 (.q(q0));
endmodule
