interface I #(parameter int DLY = 1) (input logic clk);
  logic a, r;
  if (DLY == 0) begin : gen_rsp
    assign r = a;
  end else begin : gen_dly
    if (DLY == 1) begin : gen_rsp
      always @(posedge clk) r <= a;
    end
  end
endinterface
module top (input logic clk, output logic r, output logic s);
  I u (clk);
  I #(.DLY(0)) v (clk);
  assign r = u.r;
  assign s = v.r;
endmodule
