package p;
  typedef struct packed { logic [1:0] kind; logic [3:0] v; } s_t;
  parameter s_t Tab [3] = '{'{kind: 2'd1, v: 4'd2}, '{kind: 2'd2, v: 4'd5}, '{kind: 2'd1, v: 4'd7}};
endpackage
module leaf import p::*; #(parameter s_t Sel = '{kind: 2'd2, v: 4'd5}, parameter s_t Sel2 = '{kind: 2'd1, v: 4'd7}) (output logic [2:0] q, r);
  for (genvar k = 0; k < 3; k++) begin : g
    if (Tab[k] == Sel) begin : hit assign q[k] = 1'b1; assign r[k] = 1'b0; end
    else if (Tab[k] == Sel2) begin : hit2 assign q[k] = 1'b0; assign r[k] = 1'b1; end
    else begin : miss assign q[k] = 1'b0; assign r[k] = 1'b0; end
  end
endmodule
module dut (output logic [2:0] q0, r0);
  leaf u0 (.q(q0), .r(r0));
endmodule
