interface I #(parameter int DLY = 1) (input logic clk);
  logic a, r;
  if (DLY == 0) begin : gen_rsp
    assign r = a;
  end
  else begin : gen_dly
    if (DLY == 1) begin : gen_rsp
      always @(posedge clk) r <= a;
    end
    else begin : gen_dly
      logic [DLY-1:0] q;
      assign r = q[DLY-1];
    end
  end
endinterface
module c (I i, output logic r);
  assign r = i.r;
endmodule
module top (input logic clk, output logic r);
  I u (clk);
  c c0 (.i(u), .r(r));
endmodule
