module top(input logic c, output logic [1:0] q);
  const reg cr = 1'b1;
  var reg [1:0] vr;
  reg pr;
  if (1) begin : g
    const reg gc = 1'b0;
    var reg gv;
  end
  always @(posedge c) begin
    vr <= {cr, pr};
    pr <= ~pr;
  end
  assign q = vr;
endmodule
